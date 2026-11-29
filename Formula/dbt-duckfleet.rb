class DbtDuckfleet < Formula
  desc "dbt-core v2 with DuckFleet as a built-in adapter"
  homepage "https://github.com/athvin/dbt"
  version "0.1.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.10/dbt-darwin-aarch64.tar.gz"
      sha256 "0096822aebe53d92d6cfaf42550adf6d3fbad21fe15e2137746d467c2712ed34"
    end
    on_intel do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.10/dbt-darwin-x86_64.tar.gz"
      sha256 "3e14261b6981167979622db4c8392abda48a9f4baaed19fba4b636414fe398ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.10/dbt-linux-aarch64.tar.gz"
      sha256 "8300f4caedaa0386953468127bf93e50b040c2cd9eb3cf9a37cc2c7e85823f9f"
    end
    on_intel do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.10/dbt-linux-x86_64.tar.gz"
      sha256 "12c791e00a22f229636bc666fea65b54033362a6006268bd373bc6a4fb198278"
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
