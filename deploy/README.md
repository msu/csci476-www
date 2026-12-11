# CSCI 476 website deployment

This follows the CSCI 591 setup. GitHub Actions publishes the site to GitHub Pages on each push to `main`. The MSU host periodically pulls a verified archive from Pages and serves the static files at <https://cs.montana.edu/revelle/csci476/>.

## GitHub Pages

1. The website repository is [msu/csci476-www](https://github.com/msu/csci476-www). Its root is `website/csci_476` in the course workspace.
2. In repository **Settings → Pages**, set the source to **GitHub Actions**.
3. Push `main` and check **Actions → Deploy CSCI 476 website**. GitHub shows the Pages URL in the deployment job. Confirm that `deploy-version.txt` and `csci476-site.tar.gz.sha256` are accessible there without signing in, since the MSU pull script uses anonymous HTTPS.

The build includes the checked-in Spring 2026 schedule, slides, and Flask handout. During authoring, run the existing schedule generator if you edit its source data and want to regenerate its table.

## MSU mirror

Run the pull script under the same MSU account that deploys CSCI 591. Find the absolute web path in the existing CSCI 591 configuration and confirm the corresponding `www/csci476` directory before the first deployment. Keep the script outside the public web directory. It needs Bash, curl, tar, and sha256sum.

Run once manually, using the actual MSU destination.

```bash
CSCI476_DEST_DIR=/absolute/path/www/csci476 bash /absolute/path/pull-site.sh
```

The script defaults to the [CSCI 476 Pages archive](https://msu.github.io/csci476-www/csci476-site.tar.gz). If Pages uses a different URL, set `CSCI476_ARCHIVE_URL` to the full archive URL. Once the site and version file load from the MSU URL, add a separate entry alongside the CSCI 591 job. This example checks every 15 minutes.

```cron
*/15 * * * * CSCI476_DEST_DIR=/absolute/path/www/csci476 /bin/bash /absolute/path/pull-site.sh >> /absolute/path/csci476-deploy.log 2>&1
```

The script checks the deployed commit before downloading the archive. It verifies and stages any update before replacing the served course directory. Keep site content in the website repository, since each successful deployment replaces that directory with the new build.
