class Guion < Formula
  desc "Programming language with readable syntax, explicit permissions and a built-in package registry"
  homepage "https://rmichaelthomas.github.io/guion/"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.12.0/guion-macos-aarch64.tar.gz"
      sha256 "f6b21fa1866675e79f2ffdad972902312c0be7fcceb67294aa90a31241bf6305"
    end
    on_intel do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.12.0/guion-macos-x86_64.tar.gz"
      sha256 "75b7aa45f6daea567a1d6a81f591c3d3747dadb327befee16be17b0ccee7c628"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.12.0/guion-debian-aarch64.tar.gz"
      sha256 "64b69c3ac8e241f7fc3624018a9bfa4702dd57461d5bbba9566a842aaca4664b"
    end
    on_intel do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.12.0/guion-debian-x86_64.tar.gz"
      sha256 "064b7d8848f6178e685bf4d0aae6b013a3beb04d436217773c60ef2414b480d6"
    end
  end

  def install
    # The binary finds its standard library at ../share/guion/stdlib, so keep the archive's layout.
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bin/guion"
  end

  test do
    (testpath/"main.gu").write <<~EOS
      import "std:text"

      fn main() -> Unit:
          print("ok")
    EOS
    assert_equal "ok\n", shell_output("#{bin}/guion run main.gu")
  end
end
