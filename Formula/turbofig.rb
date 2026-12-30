class Turbofig < Formula
  desc "Free, always-on bridge that lets Claude Code, Cursor and Copilot drive Figma"
  homepage "https://github.com/LukeHawkins/turbofig"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/LukeHawkins/turbofig/releases/download/v0.3.0/turbofig-aarch64-apple-darwin.tar.xz"
      sha256 "7913c5b5b0115d804f8a6120bc8ccf331cffa2aa79f0ca30c6be93afd332f118"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LukeHawkins/turbofig/releases/download/v0.3.0/turbofig-x86_64-apple-darwin.tar.xz"
      sha256 "80604d4c4da60f94c2ed49c26b754a60934ac2d82f417fbed829f5f27ce3fa6c"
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
