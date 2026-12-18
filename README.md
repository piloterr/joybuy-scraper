<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Joybuy Scraper API by Piloterr – scrape Joybuy data as JSON" width="100%"></a>
</p>

# Joybuy Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Joybuy Scraper API** lets you extract public data from Joybuy as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Joybuy Product API** — Extract one Joybuy product from its URL or SKU: price, currency, stock, images, GTIN, categories, specifications and delivery.
- **Joybuy Search API** — Search Joybuy product cards from a keyword or a search URL.

Use it for price monitoring, assortment tracking, competitor analysis, product research or catalog enrichment.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Joybuy Product API](#joybuy-product-api) | `/v2/joybuy/product` | 200 | Extract one Joybuy product from its URL or SKU |
| [Joybuy Search API](#joybuy-search-api) | `/v2/joybuy/search` | 200 | Search Joybuy product cards from a keyword or a search URL. Returns the SKU, URL, price, currency, brand, stock, rating and pagination. |

## Table of contents

- [How it works](#how-it-works)
- [Joybuy Product API](#joybuy-product-api)
- [Joybuy Search API](#joybuy-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Joybuy Product API

Extract one Joybuy product from its URL or SKU: price, currency, stock, images, GTIN, categories, specifications and delivery.

`GET | POST https://api.piloterr.com/v2/joybuy/product` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Product URL (/dp/{sku} or /dp/{slug}/{sku}) or a numeric SKU. A search URL returns 400. A bare SKU uses region (default fr). m.joybuy.* is read as www.joybuy.*. |
| `region` | string | — | Storefront when query is a bare SKU: fr (default), de, nl, be, lu, uk or gb. be and lu both use www.joybuy.nl. Ignored when query is a URL. Any other value returns 400. |
| `return_page_source` | boolean | — | When true, returns { "result": "<html>" } instead of the parsed JSON. Default false. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/joybuy/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.joybuy.fr/dp/lattafa-khamrah-dukhan-eau-de-parfum/100732399",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type JoybuyProduct = {
  id?: string;
  url?: string;
  gtin?: string;
  brand?: string;
  image?: string;
  price?: number;
  title?: string;
  images?: string[];
  rating?: number;
  seller?: string;
  series?: unknown[];
  country?: string;
  reviews?: {
    body?: string;
    date?: string;
    author?: string;
    rating?: number;
  }[];
  currency?: string;
  in_stock?: boolean;
  language?: string;
  store_id?: unknown;
  categories?: {
    id?: string;
    name?: string;
  }[];
  guarantees?: {
    title?: string;
    content?: string;
  }[];
  sales_text?: string;
  store_name?: unknown;
  unit_price?: unknown;
  return_days?: number;
  review_count?: number;
  delivery_text?: string;
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "https://www.joybuy.fr/dp/lattafa-khamrah-dukhan-eau-de-parfum/100732399",
});

const response = await fetch(`https://api.piloterr.com/v2/joybuy/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as JoybuyProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/joybuy/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.joybuy.fr/dp/lattafa-khamrah-dukhan-eau-de-parfum/100732399"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "100732399",
  "url": "https://www.joybuy.fr/dp/lattafa-khamrah-dukhan-eau-de-parfum/100732399",
  "gtin": "6290362342373",
  "brand": "LATTAFA",
  "image": "https://images4.joy-sourcing.com/product/jfsintlpro-000-product/t1/4294967296/7667712/101615961128623/767016/698d3d5dEfc4c8c8f/42b10752b5…",
  "price": 28,
  "title": "Lattafa Khamrah Dukhan Eau de Parfum Spray 100 ml",
  "images": [
    "https://images4.joy-sourcing.com/product/jfsintlpro-000-product/t1/4294967296/7667712/101615961128623/767016/698d3d5dEfc4c8c8f/42b10752b5…",
    "https://images4.joy-sourcing.com/product/jfsintlpro-000-product/t1/4294967296/3932160/61097966128709/1694649/698d3d52Ebce525b4/42b10752b5…"
  ],
  "rating": 4.8,
  "seller": "example",
  "series": [],
  "country": "FR",
  "reviews": [
    {
      "body": "Sehr schnelle Lieferung. Das Parfüm riech so gut und hält ewig. Bin sehr zufrieden.",
      "date": "2026-11-22",
      "author": "example",
      "rating": 5
    }
  ],
  "currency": "EUR",
  "in_stock": true,
  "language": "fr_FR",
  "store_id": null,
  "categories": [
    {
      "id": "4",
      "name": "Beauté"
    },
    {
      "id": "8195",
      "name": "Parfums"
    }
  ],
  "guarantees": [
    {
      "title": "Retours gratuits sous 30 jours",
      "content": "Chez Joybuy, nous voulons que vous aimiez vos achats autant que nous. C'est pourquoi nous offrons un service de retour gratuit de 30 jour…"
    },
    {
      "title": "Assistance clientèle 24h/24 et 7j/7",
      "content": "Bénéficiez d'une assistance inégalée grâce à notre service client en ligne disponible 24h/24 et 7j/7 ! Que vous ayez des questions, besoi…"
    }
  ],
  "sales_text": "500+",
  "store_name": null,
  "unit_price": null,
  "return_days": 30,
  "review_count": 48,
  "delivery_text": "Livraison dès demain Commandez avant 11:00"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `gtin` | string |  |
| `brand` | string |  |
| `image` | string |  |
| `price` | integer |  |
| `title` | string |  |
| `images` | string[] |  |
| `rating` | number |  |
| `seller` | string |  |
| `series` | any[] |  |
| `country` | string |  |
| `reviews[]` | object[] |  |
| `reviews[].body` | string |  |
| `reviews[].date` | string |  |
| `reviews[].author` | string |  |
| `reviews[].rating` | integer |  |
| `currency` | string |  |
| `in_stock` | boolean |  |
| `language` | string |  |
| `store_id` | null |  |
| `categories[]` | object[] |  |
| `categories[].id` | string |  |
| `categories[].name` | string |  |
| `guarantees[]` | object[] |  |

## Joybuy Search API

Search Joybuy product cards from a keyword or a search URL. Returns the SKU, URL, price, currency, brand, stock, rating and pagination.

`GET | POST https://api.piloterr.com/v2/joybuy/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword, or a full Joybuy search URL (/s?k=). A product URL returns 400. A keyword is searched on region (default fr). A full URL selects its own host and region is ignored. URL-encode this value when it contains ? or &,… |
| `page` | number | — | Page number, from 1. Overrides a page already present in the search URL. Omit it to keep the URL page, or to request page 1 for a keyword. |
| `region` | string | — | Storefront for a keyword: fr (default), de, nl, be, lu, uk or gb. be and lu both use www.joybuy.nl. gb is the same storefront as uk. Ignored when query is a full URL. Any other value returns 400. |
| `return_page_source` | boolean | — | When true, returns { "result": "<html>" } instead of the parsed JSON. Default false. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/joybuy/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "parfum",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type JoybuySearch = {
  results?: {
    id?: string;
    url?: string;
    brand?: string;
    image?: string;
    price?: number;
    title?: string;
    labels?: string[];
    rating?: number;
    seller?: string;
    currency?: string;
    in_stock?: boolean;
    sales_text?: string;
    discount_text?: string;
    compare_at_price?: number;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "parfum",
});

const response = await fetch(`https://api.piloterr.com/v2/joybuy/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as JoybuySearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/joybuy/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "parfum"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "100732399",
      "url": "https://www.joybuy.fr/dp/100732399",
      "brand": "LATTAFA",
      "image": "https://images4.joy-sourcing.com/product/jfsintlpro-000-product/t1/4294967296/7667712/101615961128623/767016/698d3d5dEfc4c8c8f/42b10752b5…",
      "price": 28,
      "title": "Lattafa Khamrah Dukhan Eau de Parfum Spray 100 ml",
      "labels": [
        "Livraison d'ici demain",
        "Emballage cadeau"
      ],
      "rating": 4.8,
      "seller": "example",
      "currency": "EUR",
      "in_stock": true,
      "sales_text": "500+ vendus",
      "discount_text": "53% de réduction",
      "compare_at_price": 59.9
    },
    {
      "id": "100593736",
      "url": "https://www.joybuy.fr/dp/100593736",
      "brand": "Paco Rabanne",
      "image": "https://images4.joy-sourcing.com/product/jfsintlpro-000-product/t1/4294967296/6488064/6207370107303/228320/6a9e5d0fE05f49b6a/42b10752b508…",
      "price": 50.37,
      "title": "Paco Rabanne Invictus Victory Elixir Eau de Parfum Intense Vaporisateur 50 ml",
      "labels": [
        "Livraison d'ici demain"
      ],
      "rating": 4.8,
      "seller": "example",
      "currency": "EUR",
      "in_stock": true,
      "sales_text": "100+ vendus",
      "discount_text": null,
      "compare_at_price": null
    }
  ],
  "pagination": {
    "next": "https://www.joybuy.fr/s?k=parfum&page=2",
    "page": 1,
    "per_page": 20,
    "total_pages": 36,
    "total_results": 706
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].brand` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].title` | string |  |
| `results[].labels` | string[] |  |
| `results[].rating` | number |  |
| `results[].seller` | string |  |
| `results[].currency` | string |  |
| `results[].in_stock` | boolean |  |
| `results[].sales_text` | string |  |
| `results[].discount_text` | string |  |
| `results[].compare_at_price` | number |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Price monitoring** — Track prices, promotions and availability over time to react to competitors.
- **Assortment & catalog tracking** — Follow new products, delisted items and category changes.
- **Competitor analysis** — Benchmark ranges, brands and positioning across retailers.
- **Product research** — Spot best-sellers and trends from search results.
- **Catalog enrichment** — Pull titles, images and attributes into your PIM or marketplace listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Joybuy plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Joybuy?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/joybuy/product` **200**, `/v2/joybuy/search` **200**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Joybuy API return?

Each endpoint returns structured JSON: **Joybuy Product** — `id`, `url`, `gtin`, `brand`, `image`, `price`; **Joybuy Search** — `results[]`, `results[].id`, `results[].url`, `results[].brand`, `results[].image`, `results[].price`.

### How do I paginate Joybuy results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Can I target a specific country or language?

Yes, use `region` — see the parameter tables above for accepted values.

### Can I get the raw HTML instead of JSON?

Yes. Set `return_page_source=true` and the response becomes `{"result": "..."}` with the page source.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [About You Scraper API](https://github.com/piloterr/aboutyou-scraper)
- [Action Scraper API](https://github.com/piloterr/action-scraper)
- [Adidas Scraper API](https://github.com/piloterr/adidas-scraper)
- [Aeromotors Scraper API](https://github.com/piloterr/aeromotors-scraper)
- [Aldi Scraper API](https://github.com/piloterr/aldi-scraper)
- [Alibaba Scraper API](https://github.com/piloterr/alibaba-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Joybuy is a trademark of its respective owner. This repository is not affiliated with or endorsed by Joybuy. Examples are released under the MIT license.</sub>
