Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798483922;
	b=sgmXhdJhfrutq9xdkO+LW7a9NV970ZhNEBeSZXK/1e/bTQwCw1eg5YNN5F03efLttMGs
	 gQT6YNQFXRN2d36WhOBpZOSgY0OCPvfq/IExbApNkfqjncmOQNeGVgbkOusiMdfOQ8wkB
	 8TwJfddklo+IxEWgTaHuEHb4261muDnnd357coEuADa6bwkdXyXOm2jGGan++iKGouTfK
	 Ju2tBY1tVpLCdDxz4013kIt3e8BYBizy8+8PqshbKVA4bdstVJ+eTsl7BFaTB3mNWs5Kj
	 krkgOgIU/l8i6QqeSo702pU3uvib2uOTx39q6erDnkZ5LapDDmABZ4qpdyEzgdIm6RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483922;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FFmjRI9DYAhcF/dqFWNO8joOoRjtco4WnmggvMFtrSk=;
	b=dBKNBzcGP/ftWYNwTI5vj0Z8o3i6z4MxBjr2HdBS3DkaoFPUMWJBMTERGUp+MVtOoZ1g
	 +rJWrHtT3m3fgmz7pBLFGirjVzaN4Bx1CdyNnvZZw9vTVVfEUemjYpX5UMVxsiTUACfaM
	 Jal3Wu0DQdhdeTTA1yFP5mpW+n3K/uP+gnWjPhMaRfaiJj+KZIo3EawP7f7ytaqVerZRe
	 //OaV+h9g/+WRVM+VrlV7kIz+Pg72O3lAJRawBTEwqq356Ln7+/J9WoOkcQkWF9jQEAt9
	 waTHNWv0xJbzmjzamThOd5ihZpzSVsxeXqIBw7r5CCY5VGOayB3T8OH+Ltt/KoWVSpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMB8w1W3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F28B606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 18:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMB8w1W3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D0E71F000D9;
	Mon, 28 Dec 2026 18:52:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798483922;
	bh=FFmjRI9DYAhcF/dqFWNO8joOoRjtco4WnmggvMFtrSk=;
	h=From:Subject:Date:To:Cc;
	b=TMB8w1W34kaZOtwhiHedk9l9/eSnLu4Q18HkyI35VWNkmovRP9RAkci1Di3pnFvvV
	 mnw0Woz9uSpG1yW8Nfl57UtaQk44EARsN1VDWFXuxjPdroZoo6vdRsmqEisXyKjX6u
	 VF63iy7Ry9oWKvoB5RM6brrppUCWSAGeunhiIt3XxUgA2PbtPK+JwUF40zksamRCPv
	 LSohpAufHX4pi7/JJNRa5f+AwQYAvSxXVcX0F9E8ZRU9rG7m1BjO9ihCHzvLmKenZj
	 KUF2qA2wkOJPV9G7GLpg1ar/JX/78shZXnxYX8etakCog2iwPKgpCb/AasZeIX0eNJ
	 kY4npAOAzsjUQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-net 0/4] mptcp: do not drop small skbs already acked
 by TCP
Date: Mon, 28 Dec 2026 19:51:50 +0100
Message-Id: <20261228-mptcp-rcv-small-skbs-v1-0-1975cdfb2435@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAMevMmsC/yWMQQ6CQAwAv0J6tgk0EVi/YjxALVCFdbNdiQnh7
 65ynExmNjCJKgaXYoMoq5q+fIbqVABPnR8F9Z4ZqKS6ImpxCYkDRl7Rlm6e0Z694Vkax841NVM
 LOQ1RBv38t1c4Ci8Jboeyd/8QTr8t7PsXn5wBl4MAAAA=
X-Change-ID: 20261228-mptcp-rcv-small-skbs-5e79c9976c28
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Pierre-Yves Le Borgne <pylaterreur@gmail.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2054; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=axZeJWLx2KJ7ZerSEnlqnPwp9zm7jW6GoZvNsOUvrhw=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKN1p85/vn6DEmnr8WV5wWm3s12vzzjY2yvl1fLskYe1
 dnc+leXdpSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEwk2Z6RYd7qrVrPr858Eq60
 Iexr5o3X/UYffnY0b/yg/ejCvX53AWdGhmU8NuVFb210Zk4rlC1W4n3AcOTAtJ4Vuqa7/nkVpx8
 35gUA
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
issues have been found while validating and reviewing the fixes.

- Patch 1: grow the receive buffer before dropping data, as TCP does.
  This is the fix suggested on GitHub. A fix for v7.3.

- Patch 2: with checksums, avoid a warning, and acked data not being
  freed, after a retransmission. A fix for v7.1.

- Patch 3: wake up a reader using SO_RCVLOWAT when no more data can be
  received, not to be stuck. A fix for v6.7.

- Patch 4: resend several small messages at once. Data can still be
  dropped when the buffer cannot grow, e.g. with SO_RCVBUF, or under
  memory pressure: this helps to recover a lot faster. For mptcp-next.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/651
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Matthieu Baerts (NGI0) (3):
      mptcp: csum: update the send head after a rtx
      mptcp: fix SO_RCVLOWAT hangs with small skbs
      [mptcp-next] mptcp: merge small writes with data already sent

Pierre-Yves Le Borgne (1):
      mptcp: grow rcvbuf before dropping data

 net/mptcp/protocol.c | 32 ++++++++++++++++++++++++++------
 net/mptcp/protocol.h | 23 ++++++++---------------
 2 files changed, 34 insertions(+), 21 deletions(-)
---
base-commit: 1edf99fef247efe4253b43252a37d28598d61031
base-tree: https://github.com/multipath-tcp/mptcp_net-next.git t/upstream
change-id: 20261228-mptcp-rcv-small-skbs-5e79c9976c28

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

