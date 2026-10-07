class Turbofig < Formula
  desc "The always-on Figma design agent: a Rust daemon plus a thin Figma plugin"
  homepage "https://github.com/LukeHawkins/turbofig"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/LukeHawkins/turbofig/releases/download/v0.1.0/turbofig-aarch64-apple-darwin.tar.xz"
      sha256 "3335220d1d0fc9fac05bde7503bd9bde712161cf3410dadbcdb5e17d5936a70b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LukeHawkins/turbofig/releases/download/v0.1.0/turbofig-x86_64-apple-darwin.tar.xz"
      sha256 "55532eec32a350c9d63476a343311604081ce1129a79498e014ada404d2c83ac"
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
