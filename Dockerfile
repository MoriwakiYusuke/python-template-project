# ベースイメージには軽量なslim版を指定
FROM python:3.11-slim

# コンテナ内の作業ディレクトリを作成して移動
WORKDIR /app

# パッケージのインストールに必要なファイルだけを先にコピー
COPY requirements.txt .

# 依存パッケージをインストール(キャッシュを残さずイメージを軽量化)
RUN pip install --no-cache-dir -r requirements.txt

# 実際のソースコード(srcディレクトリ)をコンテナにコピー
COPY src/ ./src/

# コンテナ起動時に src/main.py を実行する
CMD ["python", "src/main.py"]