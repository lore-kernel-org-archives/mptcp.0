Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621957;
	b=5hW4SMNiwraZRKR3sqx4elGPrCxEfx+WwxoYEa91MunhDsH+u0tHriYLdINZOpHRMkO0
	 2kaU8X4Zn1/CPhfPGd0fZ3r9hy1gikfcvbrXOHcg9AfhACFdTCMWzC9ibUzc6p7uoDjjR
	 U5heJ7R6uYrQ3grlVvrsMmoMJfhnNyJsk+lTZ/OPk2/IZefV1lYzA1fMZi7pk9N2C+wF1
	 /c6Mpxk8FgrBn3LeGgTfbkqC3gy6eQEN571I7hpRCqJBUJhVpYMRxvtFXuqYKSBB4uKup
	 NVx0ky/69LgDyHNSj+xXvgkYgY3Mq/i1JfSJRRuVQtB/6JaLIsPp/Hfwb7E9SPJ4AUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621957;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=sKJAjJu5va1oddSEdtDVHZCMI3Spx8+cbTEQfh9zl1o=;
	b=nX0YhyzlnSC6q0ztPbeKFaJXKTPpjmTO7/OHaOw5NjknYKCrT+erKKD5JqntSTIMUgJQ
	 PlAIpaD4DY1Ri5KBTps3Hma8rhZU77n5UpcB/khbfxZ3zkpk4u7kvb3xQdWgEA73tw2+h
	 hn+z8nj+OEW4ZIaAwfNX9ypTQOfycShkzWPiBXj0bT6cLl0yql6apD9wlvvPBuJC6ylWO
	 CJtRjodg+NbDYkqcVpyKiD5dasnnIIAGPRoD6svP+4gCA9v7O6WB0T+nyTZVFpw247Xtm
	 qWPMGr3R8NtIrNFnZhT4amhQJws4yQirikH+rhdPa9LPKyqI1AjwYSfVJF0E9YuGcvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbymYg2A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0C0606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 09:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbymYg2A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A5981F000D9;
	Wed, 30 Dec 2026 09:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621956;
	bh=sKJAjJu5va1oddSEdtDVHZCMI3Spx8+cbTEQfh9zl1o=;
	h=From:Subject:Date:To:Cc;
	b=MbymYg2AI73xOfJHzYY8N71o7+HeLzmsSokJSfWCa623o/8tvQJ2rrhdoJmjCPvzK
	 5v9/1nu9oLTtYFPecggrIHbL0ERtGfRezJP0vFScRI6zSMNbTP+nW1ucW8x0RpTuAk
	 eoNedDsMcYNb8ICOrLIEaYcRtwWrjkjGafeVFVsN2MuhieD0Pa4RThtuiqjSF3Lagz
	 f3syFJu4h9HA/1JeuSKsebbeZhgUh1nXHl7Y9vinm3IwFDNNqOae+SBqypYVMe4pJo
	 IQo4LHeGmGLNOSqb3Vql2stg37GcDh9rG4nXWR9G1DchGTURTrjNiwenVh+A6L8cC3
	 29o0XB46oueaA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-net v2 0/8] mptcp: do not drop small skbs already
 acked by TCP
Date: Wed, 30 Dec 2026 10:12:15 +0100
Message-Id: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPDKNGsC/32OzQ6CMBCEX8Xs2TW0yk89+R6GA5QFKlBItzYaw
 rvLz93jZOabmRmYnCGG+2kGR8GwGe0q5PkEui1sQ2iqVYOMZCKkzHCYvJ7Q6YA8FH2P3JWMMaV
 KK5UmWmawopOj2nz22icchCUP+WHxu3yR9lvtFm4N+9F99wtB7Mj/tSAwQqHSWFd1KW/X+NGRs
 9RfRtdAvizLD5suayLWAAAA
X-Change-ID: 20261228-mptcp-rcv-small-skbs-5e79c9976c28
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Pierre-Yves Le Borgne <pylaterreur@gmail.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3398; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=ag4FYPX9gNMXl4Gyr3bCaPTgLOlpZKgelV01qEhUjlw=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNTv357NjBtS5O7XawF+eyq85PDpm+vDRV8PZB34W15
 9LdFuvs6ihlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZiINhcjQ9M0JrZP8aFpiWo9
 Z1RO82zK7TRgWu7ovpPfblLnM67QOIb/XnsMGcuTXOXeF9/8vyKyff2Df3sDtV3e33B59+fjXiZ
 7FgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Since v7.3, when the receive buffer of an MPTCP socket is full, the new
data is dropped, while it has already been acked by the subflows: it can
only be recovered by MPTCP-level retransmissions, which is slow. Small
skbs use a lot more memory than what the announced window accounts for:
they can fill the buffer well before the end of this window, e.g. when
the reader is paused, or when the paths have different latencies. The
transfer is then stuck for seconds, or even minutes.

This issue has been reported on GitHub, with a VPN over MPTCP. The other
issues have been found while validating and reviewing the fixes, and a
related patch from Lin Lei.

- Patches 1-2: grow the receive buffer before dropping data, as TCP
  does, and accept more small skbs in the backlog. The first one is the
  fix suggested on GitHub. Fixes for v7.3.

- Patch 3: with checksums, avoid a warning, and acked data not being
  freed, after a retransmission. A fix for v7.1.

- Patch 4: wake up a reader using SO_RCVLOWAT when no more data can be
  received, not to be stuck. A fix for v6.7.

- Patch 5: give the receive buffer of the MPTCP socket to the new
  subflows: the ones joining late, e.g. for a handover, could be limited
  to a small window until the end of the connection. A fix for v5.9, but
  not urgent: for mptcp-next.

- Patches 6-7: with checksums, avoid an ignored DATA_ACK, and a late
  DATA_FIN, after a retransmission. Fixes for v7.1, but not urgent: for
  mptcp-next.

- Patch 8: resend several small messages at once. Data can still be
  dropped when the buffer cannot grow, e.g. with SO_RCVBUF, or under
  memory pressure: this helps to recover a lot faster. For mptcp-next.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/651
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v2:
- Patch 1: fix a slow bulk transfer after having received small skbs.
- Patch 2: new, the backlog was also dropping small skbs.
- Patch 3: only the notes have been updated.
- Patch 4: also wake up the reader when data is dropped.
- Patch 5: new, for an issue found while reviewing a patch from Lin Lei.
- Patches 6-7: new, for other issues with checksums and retransmissions.
- Patch 8: free the acked part of a fragment not fully sent.
- Link to v1: https://patch.msgid.link/20261228-mptcp-rcv-small-skbs-v1-0-1975cdfb2435@kernel.org

---
Matthieu Baerts (NGI0) (7):
      mptcp: don't drop small skbs in the backlog
      mptcp: csum: update the send head after a rtx
      mptcp: fix SO_RCVLOWAT hangs with small skbs
      [mptcp-next] mptcp: propagate rcvbuf to new subflows
      [mptcp-next] mptcp: csum: update snd_nxt before a rtx
      [mptcp-next] mptcp: csum: send the DATA_FIN after a rtx
      [mptcp-next] mptcp: merge small writes with data already sent

Pierre-Yves Le Borgne (1):
      mptcp: grow rcvbuf before dropping data

 net/mptcp/options.c  |   1 +
 net/mptcp/protocol.c | 109 ++++++++++++++++++++++++++++++++++++---------------
 net/mptcp/protocol.h |  25 +++++-------
 3 files changed, 88 insertions(+), 47 deletions(-)
---
base-commit: b9ec3d23740e087b79ac413204ba95bdd168c478
base-tree: https://github.com/multipath-tcp/mptcp_net-next.git t/upstream
change-id: 20261228-mptcp-rcv-small-skbs-5e79c9976c28

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

