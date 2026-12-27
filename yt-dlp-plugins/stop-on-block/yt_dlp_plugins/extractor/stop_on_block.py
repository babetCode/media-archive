"""Stop the whole yt-dlp run when YouTube blocks or rate-limits us.

Other errors (private, deleted, members-only videos...) are left alone, so
yt-dlp reports them and moves on to the next video as usual.
"""
import re

from yt_dlp.extractor.youtube import YoutubeIE
from yt_dlp.utils import DownloadCancelled, ExtractorError

BLOCKED = re.compile(
    r'not a bot'
    r'|rate-limited by YouTube'
    r'|requiring a captcha'
    r'|HTTP Error 429'
    # Every request for the video failed. This is how HTTP 429 usually ends up
    # (yt-dlp only warns about the 429 itself), or YouTube is unreachable.
    r'|Failed to extract any player response',
    re.IGNORECASE)


class StopOnBlockIE(YoutubeIE, plugin_name='stop-on-block'):
    def _real_extract(self, url):
        try:
            return super()._real_extract(url)
        except ExtractorError as e:
            if BLOCKED.search(str(e)):
                raise DownloadCancelled(
                    f'STOPPED: YouTube is blocking us or unreachable, wait before retrying. {e}') from e
            raise
