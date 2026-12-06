class Guion < Formula
  desc "Programming language with readable syntax, explicit permissions and a built-in package registry"
  homepage "https://rmichaelthomas.github.io/guion/"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.13.0/guion-macos-aarch64.tar.gz"
      sha256 "088673f1564ce043cae42a35c22eac0a3f51239cdf96252e514992266bc8f6c1"
    end
    on_intel do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.13.0/guion-macos-x86_64.tar.gz"
      sha256 "8dc90a353fbd0cb0fb39bc8f9341cbd40528ece2a567bf1f733be311cb156555"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.13.0/guion-debian-aarch64.tar.gz"
      sha256 "ce1d3e9d733d2893df1e0d77b663dc8c8a2bf6c83026dc64a99c7073fa6be9e6"
    end
    on_intel do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.13.0/guion-debian-x86_64.tar.gz"
      sha256 "301fc2db9546d02991555276cc0cf5a929163788fc3d6f4d936b883a4c8c3cd1"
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
