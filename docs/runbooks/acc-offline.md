# acc is offline

Reign is not under active development, so the acceptance site
(`reign.acc.steenman.me`) and everything behind it were destroyed. Prod was
never deployed.

## What is left in AWS

- The DynamoDB table `reign-game-acc-puzzle-pool` with its data (puzzles, play
  history, leaderboards). It has no public access.
- The Terraform state, plus the ACM certificate and DNS record, which are
  managed outside this repo.

Merges to `main` still run CD, but it now only applies the database root and
checks that the site does not answer.

## Bringing it back

1. Revert the commit that added this file, and the later one that empties the
   frontend bucket in `cd.yml`, and merge. CD recreates the stack,
   rebuilds the frontend and runs the normal post-deploy verification.
2. Check that `CLERK_PUBLISHABLE_KEY` and `CLERK_SECRET_KEY` in the `acc`
   GitHub Environment are current first. The SSM copies were destroyed, so the
   recreated ones are filled from there.
3. The new CloudFront distribution has a different `*.cloudfront.net` name.
   Point the `reign.acc.steenman.me` CNAME at it (see `custom-domain.md`).

## Removing the data too

Remove `module.database` from `infra/envs/acc/main.tf`. That deletes the table
permanently: point-in-time recovery is off.
