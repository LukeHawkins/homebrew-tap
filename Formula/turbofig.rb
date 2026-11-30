class Turbofig < Formula
  desc "Free, always-on bridge that lets Claude Code, Cursor and Copilot drive Figma"
  homepage "https://github.com/LukeHawkins/turbofig"
  version "0.2.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/LukeHawkins/turbofig/releases/download/v0.2.2/turbofig-aarch64-apple-darwin.tar.xz"
      sha256 "b060becfaa48608cfdb53cd6bffe2ed71372ffe21fb48eec3f9b21121a1d0b07"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LukeHawkins/turbofig/releases/download/v0.2.2/turbofig-x86_64-apple-darwin.tar.xz"
      sha256 "4bb9156e14390a3207d8c2be6a03678407610fabbee53e3204f37e664435b26f"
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
