# SmellGood

macOS 的 Go code smell 檢視器，唯讀：函式指標超標、重複程式碼、分層違規、大型型別、全域狀態、資料叢集、修改熱點、簽名與呼叫鏈、golangci-lint 的 Lint；函式指標、重複與分層合成一個 Smell Score。內附命令列工具 `go-smell`。

## 安裝

```sh
brew tap evai-forge/smellgood
brew trust evai-forge/smellgood
brew install --cask smellgood
```

需要 Apple Silicon 的 Mac、macOS 14 以上。更新用 `brew upgrade --cask smellgood`。

「Lint」畫面要用 golangci-lint（它依賴 Go），所以這個 cask 會一併安裝它們，不用另外裝。

## 命令列

裝好之後就有 `go-smell` 指令（連結到 App 內附的那一份）：

```sh
go-smell .        # 目前這個資料夾的函式指標
go-smell -dup .   # 重複程式碼
go-smell -h       # 全部選項
```

下載檔在 [Releases](https://github.com/evai-forge/homebrew-smellgood/releases)。
