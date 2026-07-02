Parse the Apache-style access log located at `/app/access.log`.

Generate a JSON report at `/app/report.json`.

Success criteria:

1. Create `/app/report.json`.
2. The output must be valid JSON.
3. The JSON object must contain exactly these fields:
   - `total_requests`
   - `unique_ips`
   - `top_path`
4. `total_requests` must equal the total number of log entries.
5. `unique_ips` must equal the number of unique client IP addresses.
6. `top_path` must equal the most frequently requested URL path.