<!-- SPDX-License-Identifier: MIT -->

# LESO release procedure

The first public release is `v0.1.0`. Release from `production`; the two unfinished Fischer–Tropsch and energy-accounting branches are outside this release.

1. Create a release branch from the current `production` branch. Update `CHANGELOG.md`: replace “pending first release” with the actual release date and check that every included LESO term and direct OEO seed import is listed. Keep `VERSION`, `CITATION.cff`, and the three OMN version IRIs at `0.1.0`. Add the actual `date-released` to `CITATION.cff` only when publishing.
2. Run `ROBOT_JAR=/path/to/robot.jar bash src/ontology/build.sh`. ROBOT 1.9.10 and Java 11 or newer are required. The script converts all three OMN files, merges the pinned OEO 2.14.0 import, checks each LESO source with ROBOT Report, and runs ELK on the merged ontology. Resolve any errors. Review warnings. Four synonym warnings are currently known in the industry and transport modules.
3. Open a pull request into `production`. Confirm that **Ontology validation** passes, review the release notes and OWL artifacts, then merge the PR. Do not tag a feature branch.
4. In repository Settings → Pages, set the source to **GitHub Actions**. Confirm that Actions can write releases and deploy Pages. Create and push an annotated tag on the merged `production` commit:

   ```bash
   git switch production
   git pull --ff-only
   git tag -a v0.1.0 -m "LESO 0.1.0"
   git push origin v0.1.0
   ```

5. The tag workflow checks `VERSION`, rebuilds and validates the ontology, attaches the four OWL files to the GitHub Release, and deploys the documentation page. If a draft release already exists, it uploads the files to that draft; publish the draft after checking its notes. Otherwise the workflow creates a published release with generated notes.
6. Confirm that the tag workflow passed, the release has `leso-full.owl` and the three modular OWL files, and the Pages links download the expected files. Check that the release date in `CHANGELOG.md` and `CITATION.cff` matches the publication date.

Generated OWL files live in `build/` and are ignored by Git. The source of record is the OMN files in `src/ontology/`.
