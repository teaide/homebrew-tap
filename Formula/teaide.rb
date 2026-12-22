class Teaide < Formula
  desc "IDE where people review and agents write"
  homepage "https://teaide.dev/"
  version "0.1.6"
  license "FSL-1.1-ALv2"

  if Hardware::CPU.arm?
    url "https://teaide.dev/download/0.1.6/teaide-0.1.6-linux-arm64.tar.gz"
    sha256 "5874f0c77b19c3b7d1825f4207d76dfeb9c0b7ef4c03e085304b0f828203635f"
  else
    url "https://teaide.dev/download/0.1.6/teaide-0.1.6-linux-amd64.tar.gz"
    sha256 "91bed28f27e321d6317a8caf86d0dbf23f66cf1358d8a15dcd563ad58880584b"
  end

  livecheck do
    url "https://teaide.dev/download/latest/SHA256SUMS"
    regex(/teaide[._-]v?(\d+(?:\.\d+)+)-linux-/i)
  end

  depends_on :linux

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/teaide"
    (share/"applications").install libexec/"share/applications/teaide.desktop"
    (share/"icons/hicolor/scalable/apps").install libexec/"share/icons/hicolor/scalable/apps/teaide.svg"
    inreplace share/"applications/teaide.desktop", /^Exec=.*/, "Exec=#{opt_bin}/teaide"
  end

  def caveats
    <<~EOS
      TeaIDE needs glibc 2.35 or later (Ubuntu 22.04, Debian 12, Fedora 36, current Arch).
      Run teaide; it opens its page in Chrome's or Chromium's app window when one is installed.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teaide version")
  end
end
