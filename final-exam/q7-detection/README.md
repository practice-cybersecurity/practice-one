# Question 7: Kestrel VPN and Admin Portal Logs

Two synthetic log files cover 1 December 2026. All times are West Africa Time (WAT, UTC+1).

| File | Format | Sourcetype |
| --- | --- | --- |
| `vpn_auth.log` | Timestamp followed by key=value fields | `kestrel:vpn` |
| `portal_access.log` | Apache combined access log | `access_combined` |

## Import into your own Splunk environment

1. Use a Splunk installation you are authorised to administer. No paid purchase is required by this exercise; use an available local training environment.
2. In Settings > Indexes, create an events index named `practice_one`.
3. Choose Add Data > Upload and select `vpn_auth.log`.
4. Create or select the sourcetype `kestrel:vpn`. In preview, ensure one line becomes one event. The timestamp format is `%Y-%m-%d %H:%M:%S`; set the timezone to `Africa/Lagos` (UTC+1) because this file has no explicit offset.
5. Select the `practice_one` index, finish the import and confirm that the timestamp is 1 December 2026, not the upload date.
6. Repeat with `portal_access.log`, selecting `access_combined` and the same index. Its timestamp format is `%d/%b/%Y:%H:%M:%S %z`; retain the explicit `+0100` offset.
7. Set the search time picker to All time or a range covering 1 December 2026. Avoid importing twice, which would inflate counts.

Start with this ingestion check, which does not answer the investigation:

```spl
index=practice_one
| stats count by sourcetype
```

Confirm that VPN fields such as `event`, `user` and `src_ip` are extracted. If automatic key=value extraction is unavailable, use `| extract` in your search or define search-time field extractions. Inspect the portal fields before writing detections; extraction names can differ by installation. Retain `_raw` as evidence and document any `rex` extractions you add.

The source IPs include documentation public ranges and fictional private lab addresses. They are evidence to analyse, never targets to contact. A response byte count supports the size of an export response; it does not prove the exact contents of a file or subsequent use of the data.
