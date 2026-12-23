class Teaide < Formula
  desc "IDE where people review and agents write"
  homepage "https://teaide.dev/"
  version "0.1.11"
  license "FSL-1.1-ALv2"

  if Hardware::CPU.arm?
    url "https://teaide.dev/download/0.1.11/teaide-0.1.11-linux-arm64.tar.gz"
    sha256 "58a0459e631b2f035dec8117c542cddaf4448806bb02b00e8dcd3d902bb77282"
  else
    url "https://teaide.dev/download/0.1.11/teaide-0.1.11-linux-amd64.tar.gz"
    sha256 "0c7da8cc9e9d88bc6f9c9f10e2efd9224af4195ec367a41e504f275ed653ba0b"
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
