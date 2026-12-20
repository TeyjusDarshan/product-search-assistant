echo "data/" >> .gitignore
mkdir -p data/raw
BASE=https://github.com/amazon-science/esci-data/raw/main/shopping_queries_dataset
curl -L -o data/raw/shopping_queries_dataset_products.parquet "$BASE/shopping_queries_dataset_products.parquet"
curl -L -o data/raw/shopping_queries_dataset_examples.parquet "$BASE/shopping_queries_dataset_examples.parquet"
