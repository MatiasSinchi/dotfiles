**Title:** video_details fails on collaboration videos: "could not find secondary_info"

**Version:** rustypipe 0.11.4 (via youtube-tui 0.9.4), also present on current `main`

**Steps to reproduce**

```rust
rp.query().video_details("eb01q2oPSEM").await
```

`eb01q2oPSEM` is a collaboration video ("Drumeo and El Estepario Siberiano"). Any video with several channels as collaborators fails the same way.

**Error**

```
extraction error: invalid data from YT: could not find secondary_info
```

**Cause**

For collaboration videos, `videoSecondaryInfoRenderer.owner.videoOwnerRenderer` no longer contains `title` or `thumbnail`. Instead it has:

- `attributedTitle` (`"Drumeo and El Estepario Siberiano"`)
- `avatarStack.avatarStackViewModel.avatars[]`
- `navigationEndpoint.showDialogCommand.panelLoadingStrategy.inlineContent.dialogViewModel.customContent.listViewModel.listItems[]`, a "Collaborators" dialog. Each `listItemViewModel` has `title.content` (channel name), `title.commandRuns[].onTap.innertubeCommand.browseEndpoint.browseId` (channel ID) and `subtitle.content` (`"@handle • 5.79M subscribers"`).

`VideoOwnerRenderer.title` is required, so the whole `VideoSecondaryInfoRenderer` fails to deserialize. It gets skipped, and extraction ends with "could not find secondary_info".

**Possible fix (tested locally)**

Make `title` optional and `thumbnail` default. Parse the collaborators dialog from `navigationEndpoint`, and when `title` is missing, use the first collaborator as the video's channel (name, ID, subscriber count from the subtitle). With this change both the collaboration video above and regular videos load correctly. Patch attached (against v0.11.4).

It might also be worth exposing the full list of collaborators in `VideoDetails`.
