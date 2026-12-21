class Guion < Formula
  desc "Programming language with readable syntax, explicit permissions and a built-in package registry"
  homepage "https://rmichaelthomas.github.io/guion/"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.15.0/guion-macos-aarch64.tar.gz"
      sha256 "83f4791b3626f39eda8c397f2178b454944118dfe73a3da74de970f725a9d01d"
    end
    on_intel do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.15.0/guion-macos-x86_64.tar.gz"
      sha256 "88ac685fe800f102d73783de37be40c9659b7ce45a94b701b7ea73aceb6e3438"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.15.0/guion-debian-aarch64.tar.gz"
      sha256 "71d123ae38eab0a45eb2eb283e62f0c1d90396d38ea21771123a9d512ff5a805"
    end
    on_intel do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.15.0/guion-debian-x86_64.tar.gz"
      sha256 "ae8511a71aff709cee7f15c537d737f400adff5b377271fb0e4ecff4ef5f126d"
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
