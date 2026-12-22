class Teaide < Formula
  desc "IDE where people review and agents write"
  homepage "https://teaide.dev/"
  version "0.1.3"
  license "FSL-1.1-ALv2"

  if Hardware::CPU.arm?
    url "https://teaide.dev/download/0.1.3/teaide-0.1.3-linux-arm64.tar.gz"
    sha256 "6f709373dd4d936bb60358e00ca081c73db3bf49162f4bd4f2517f1a15e9ebd6"
  else
    url "https://teaide.dev/download/0.1.3/teaide-0.1.3-linux-amd64.tar.gz"
    sha256 "8e325a13d9ef03f481ee05d511fd60a297af50fe033d364c6c70d9f5fafd43b0"
  end

  livecheck do
    url "https://teaide.dev/download/latest/SHA256SUMS"
    regex(/teaide[._-]v?(\d+(?:\.\d+)+)-linux-/i)
  end

  depends_on "patchelf" => :build
  depends_on "curl"
  depends_on "libev"
  depends_on :linux

  def install
    libexec.install Dir["*"]
    rpath = [formula_opt_lib("libev"), formula_opt_lib("curl")].join(":")
    %w[teaide teaide-mcp].each do |program|
      system "patchelf", "--add-rpath", rpath, libexec/"bin"/program
    end
    bin.install_symlink libexec/"bin/teaide"
    (share/"applications").install libexec/"share/applications/teaide.desktop"
    (share/"icons/hicolor/scalable/apps").install libexec/"share/icons/hicolor/scalable/apps/teaide.svg"
    inreplace share/"applications/teaide.desktop", /^Exec=.*/, "Exec=#{opt_bin}/teaide"
  end

  def caveats
    <<~EOS
      TeaIDE needs glibc 2.38 or later (Ubuntu 24.04, Debian 13, Fedora 39, current Arch).
      Run teaide; it opens its page in Chrome's or Chromium's app window when one is installed.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teaide version")
  end
end
