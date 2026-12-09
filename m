Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819366;
	b=DplG3DnFBw5jTI8q5N3+578rwTk4mwPFZn5kwB+PAlqoAaLKTaMiFiYs5BXqoy4VDU56
	 AlB1+w6J0918zT3HkqsItDURch+zAzLWzskmvSA+7QJ6MwnO8zR+ZKnSWW2IuJ+Zkzn5i
	 vv7o8pk0TfZvGEe3AT9H4vcTbDuTF0yOLlQC+BTOCfEe9Fc7lmtxWHYoHeL7NA/nX91kL
	 g4j0na7mn90Jni8jEh3qQuKyLXBOyLhcPfYeFG0F9Q0oyVgIbNKRf3rQNNfZ31WycnWon
	 hBzRxVHMGKcMGomI9bz06Ru4f4kEDTfQUfqZlBs/+g97eJlyQdgGbs01oXpp8gH9ckw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819366;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Umd95vcz7m7uCsPnf2kwd6CMLDS2GQuuNffosekuaaI=;
	b=pp5VHWV79HN3dYIHATnbhAWAT6vgRZeNK16enAxRiXui4YBwaUQHIltd0BRTuZeVzY/j
	 EgPjjk3OzCUef6dKfSgDyW2LkpKMnf964QUMLVTj+gritpvW0oIKctTp/I4v7AD1a7Bj3
	 JwZ7MZ7j4K5Z320nkA69F+ozb+K4lY2IIniOOxVbP0k/6A4fdIBcyRvanYxGG4EMGBIUl
	 0AB5AASMUtw9B8qW14rVJBGQ2P/00YEI6r1gQE/z7Ov5S7bSY3xYV4TEfFFYnq0567VNL
	 e0Bj+bOWTcgTOLX9UNVqsQUi0XBDJAjqoeFKI6/5ooXB697ZSYQFreYljN/FAuX1VNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IzY4X65/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442FD606A32F;
	Wed,  9 Dec 2026 12:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IzY4X65/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B1811F0092B;
	Wed,  9 Dec 2026 12:29:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819365;
	bh=Umd95vcz7m7uCsPnf2kwd6CMLDS2GQuuNffosekuaaI=;
	h=From:Subject:Date:To:Cc;
	b=IzY4X65/8xk+GQASI52tAhdYmFhuHzkr4Oq0CU/1d4w4LSZc94qj10B2xad0D8rKC
	 vx07wQx95T7PlktLs4RWbTZBKiqc1jNjTSwY+mDsMsF76qiXEq5UBTs41/EHgGv1cg
	 bvws3muaBj0RpFjGeUESZTkacOgWT2mlRGHlu74qysB/OlUpcHIVhBgMnZL09rGcRN
	 EuUi9k94Ipnhwdxjc3ZgHnQTpKEuft8F0pWwyNKUfExoBAGs9bxZytyi2tg+KL7hmK
	 tPkEfUZc7IDyWkoSumvcPl/hxhGfbKsWkQKMf+ola0ISMjko9GGQJl2JqRQaG8AOAR
	 MoX2qbleeAXhg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH net 0/9] mptcp: misc fixes for v7.4-rc8
Date: Wed, 09 Dec 2026 13:28:46 +0100
Message-Id: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMAxFf2Xk2UBbhiv+ivhQY6oRVktTRRj79
 0X3eC73nAWUm7DCaVig8UdUXsXAHwagRyp3RrkZQ3Dh6IOLWLjjXDtVnEUJs3xZccIRG0WcfMp
 pdORy9GCJ2vh/sMIZzITLPur7+mTqvzCs6wYQ5/n7hQAAAA==
X-Change-ID: 20261208-net-mptcp-misc-fixes-7-4-rc8-71afa40c0f81
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2587; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=qyfnhkiYucu8KXxpqfA4/4lh8aEx7iukXMaPDnXwHqI=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIlPXs+bcx5ZqWRm3Qm5sTWBwrxnyqfXvmy6LyRSkCw9
 7az+3bzdpSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEzkPA8jQ0PwNq7eTPsf2uF/
 21Lk4n6lLU0uiyywFZv0T/N9ibD3BEaGP1zqvveFZl7VXH6tQvnf05Vuy+4nXrvS7WfVqHBWdTU
 XHwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Here are some unrelated fixes:

- Patch 1: in a memory shortage, retry pushing the data left unsent, not
  to stall an idle connection. A fix for a fix introduced in v6.19 and
  backported to v6.1.

- Patch 2: after a fallback to TCP, send a reset when closing with
  unread data, as TCP does: the peer got a truncated stream, followed by
  EOF. A fix for a fix introduced in v6.18 and backported to v6.1.

- Patch 3: start the close timeout when only the initial subflow is
  left, and has been shut down, e.g. after a FIN without DATA_FIN:
  send() or recv() calls stayed blocked for good. A fix for a fix
  introduced in v6.6 and backported to v6.1.

- Patch 4: with SYN cookies, do not let ACKs without MP_JOIN fill the
  accept queue of the listener of a port-based endpoint: new subflows
  were then refused, and the netns pinned. A fix for v5.12.

- Patch 5: close a subflow reset because of a bad mapping, not to keep
  the connection without subflow, and blocked, for good. A fix for
  v5.12.

- Patch 6: after an MP_FAIL, send the infinite mapping in a single
  segment, not to stall the connection. A fix for v5.19.

- Patches 7-9: do not fall back to TCP while old data is in flight, and
  stop resending data to a peer that fell back: when a middlebox removed
  the MPTCP options, the stream could be silently corrupted, with data
  delivered twice, or more. Fixes for v5.19, and for a fix introduced in
  v6.12 and backported to v5.15.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Chris Mason (5):
      mptcp: arm the rtx timer if a push leaves data behind
      mptcp: drop non-MP_JOIN cookie ACKs on PM listeners
      mptcp: close a subflow reset for a bad mapping
      mptcp: do not fallback while old data is in flight
      mptcp: stop resending data to a peer that fell back

Matthieu Baerts (NGI0) (4):
      mptcp: reset the subflow on abort after fallback
      mptcp: start close timeout on initial sf shutdown
      mptcp: send the infinite map in a single segment
      mptcp: don't resend data acked without MPTCP opts

 net/mptcp/mib.h      |  2 +-
 net/mptcp/options.c  | 19 ++++++++++++
 net/mptcp/protocol.c | 85 +++++++++++++++++++++++++++++++++++++++++-----------
 net/mptcp/protocol.h | 11 ++++++-
 net/mptcp/subflow.c  | 12 ++++++--
 5 files changed, 108 insertions(+), 21 deletions(-)
---
base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
change-id: 20261208-net-mptcp-misc-fixes-7-4-rc8-71afa40c0f81

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

