class Turbofig < Formula
  desc "Free, always-on bridge that lets Claude Code, Cursor and Copilot drive Figma"
  homepage "https://github.com/LukeHawkins/turbofig"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/LukeHawkins/turbofig/releases/download/v0.2.0/turbofig-aarch64-apple-darwin.tar.xz"
      sha256 "bfdfb3e58513f795093cd0a073e86c55a4ac44b14627ddbcbd5ed62bf1a12e80"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LukeHawkins/turbofig/releases/download/v0.2.0/turbofig-x86_64-apple-darwin.tar.xz"
      sha256 "6a44b14474b9f4852ac03c0153c4bb61001c56122826554cc60c0e7402a9fbd2"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "x86_64-apple-darwin":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "turbofig"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "turbofig"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
