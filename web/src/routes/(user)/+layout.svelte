<script lang="ts">
  import { page } from '$app/state';
  import UploadCover from '$lib/components/shared-components/drag-and-drop-upload-overlay.svelte';

  import { assetViewingStore } from '$lib/stores/asset-viewing.store';
  import type { Snippet } from 'svelte';
  interface Props {
    children?: Snippet;
  }

  let { children }: Props = $props();
  let { isViewing: showAssetViewer, setAsset, setAssetId, gridScrollTarget } = assetViewingStore;

  // $page.data.asset is loaded by route specific +page.ts loaders if that
  // route contains the assetId path.
  $effect(() => {
    // Explicitly reference the param to ensure this effect re-runs on param changes
    const assetIdParam = page.params.assetId;

    if (page.data.asset) {
      setAsset(page.data.asset);
    } else if (assetIdParam) {
      // When returning via history.back() to a route with assetId,
      // page.data.asset won't be loaded (no loader re-run).
      // Load it directly from the route params.
      setAssetId(assetIdParam).catch(() => {
        $showAssetViewer = false;
      });
    } else {
      $showAssetViewer = false;
    }
  });

  $effect(() => {
    const asset = page.url.searchParams.get('at');
    $gridScrollTarget = { at: asset };
  });
</script>

<div class:display-none={$showAssetViewer}>
  {@render children?.()}
</div>
<UploadCover />

<style>
  :root {
    overscroll-behavior: none;
  }
  .display-none {
    display: none;
  }
</style>
