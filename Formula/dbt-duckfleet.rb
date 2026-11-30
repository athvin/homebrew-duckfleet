class DbtDuckfleet < Formula
  desc "dbt-core v2 with DuckFleet as a built-in adapter"
  homepage "https://github.com/athvin/dbt"
  version "0.1.18"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.18/dbt-darwin-aarch64.tar.gz"
      sha256 "fcc68e997069f22a8dcfac48da048d601d11ee85628fe867f69ee4e8dda0ccc0"
    end
    on_intel do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.18/dbt-darwin-x86_64.tar.gz"
      sha256 "b3016513d16f65af0599bd00667c82e979e74c3f4ae986173584ad8095c3b9dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.18/dbt-linux-aarch64.tar.gz"
      sha256 "fe8e5f80bd716e38bcd9278e8d30ea6641656fcaa6c5d4c570f082c9a9043a29"
    end
    on_intel do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.18/dbt-linux-x86_64.tar.gz"
      sha256 "49fa7a3883cc445f9e5e0782d3be1fa966a54706ecb8019dc5c3f5c82aeb6fbe"
    end
  end

  # Installs a `dbt` command: unlink any other dbt (pip, pipx) on PATH first.
  def install
    bin.install "dbt"
  end

  test do
    assert_match "dbt", shell_output("#{bin}/dbt --version")
  end
end
