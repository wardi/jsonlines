---
layout: default
title: On the web
---

These are a few notable projects that use or support JSON Lines:

- [Apache Spark](https://spark.apache.org/docs/latest/sql-data-sources-json.html)
  reads JSON datasets with one object per line.
- [ClickHouse](https://clickhouse.com/docs/interfaces/formats/JSONEachRow)
  supports JSON Lines input and output through its `JSONEachRow` format.
- [Firefox](https://developer.mozilla.org/en-US/docs/Mozilla/Firefox/Releases/155)
  supports JSON Lines in its JSON viewer.
- [Google BigQuery](https://cloud.google.com/bigquery/docs/loading-data-cloud-storage-json)
  loads newline-delimited JSON data from Cloud Storage.
- [Kubernetes](https://kubernetes.io/docs/tasks/debug/debug-cluster/audit/#log-backend)
  writes audit events in JSON Lines format with its log backend.
- [Logstash](https://www.elastic.co/docs/reference/logstash/plugins/plugins-codecs-json_lines)
  supports newline-delimited JSON streams through its `json_lines` codec.
- [Scrapy](https://docs.scrapy.org/en/latest/topics/feed-exports.html#json-lines)
  exports scraped data as JSON Lines.
- [Shopify](https://shopify.dev/docs/apps/build/apis/graphql-admin/bulk-operations/queries)
  provides bulk query results as JSON Lines files.
