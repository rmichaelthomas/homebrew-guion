class Guion < Formula
  desc "Programming language with readable syntax, explicit permissions and a built-in package registry"
  homepage "https://rmichaelthomas.github.io/guion/"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.11.0/guion-macos-aarch64.tar.gz"
      sha256 "6fa8f229fd9a5ea05384568600193cfe9ed2dcfdfd49b322ffa36c90844a3365"
    end
    on_intel do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.11.0/guion-macos-x86_64.tar.gz"
      sha256 "162d82e21bd31771b1d51f14b00b060ba566b1d1f437978958fa6d466ede8e94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.11.0/guion-debian-aarch64.tar.gz"
      sha256 "68d7fef09f25534bec6b57bc5d3d43bc5f531ef9a8bffd589ce9b91351a7b42c"
    end
    on_intel do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.11.0/guion-debian-x86_64.tar.gz"
      sha256 "66fb41d8e163151c3ccf885920c87104dde9dec79ac4eccdb34a090091cd113b"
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
