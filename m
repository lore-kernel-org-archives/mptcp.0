Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201492;
	b=tIUKmyeNpD99pGEC46WEu5CTEUukZUA4LLLR9/iYkCXYpA8u6U2adNevC+tBzeSjVRhE
	 taY6GtiJe8dj1boprlEjhRkefTWnq/7zskHq2rdSR8TSAbeMUcR1yhkme5aK47VAURFm0
	 j2gtTGMLovywofN2noi+j2JCal9dUc7O3kSqHc/TyNcT7GGbcUuWom4DHWjOyguNaHuJp
	 yfPg2x+kgegcpHMnCaabFu/k/by86Uk5/5nilRxye30IAKNhBSyiBvgnxoc1timIShxho
	 yIY8B3sgYgByLjfnU8U5d9vcfnbox7kHdLvrXvtGHLIMPThvmDZK/ha8m4tfdEyMOHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201492;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HsLelwNcyAjd4zO6s9v5G+ZItFBaeysp2PudQ2RWPJk=;
	b=HIRaHxPWq4VLqlXl00zZ0n9wAtN57+dHM/tKQJWJKM0kiF2rZyI38f+26owr9evy0Mgc
	 jQatG14gxcV7ILFuDOJKoIludySSpW5YTy0j4HE5aDGYPvJWo3hWK3ALYAx83Kd66Ognh
	 Iw+qc2prXmz7W9QZlTVgC4OVFfl/aJPWoNzpZsmZhsH8LSbPX4CBweq//XBu3q5jbdcUv
	 BrrrNXzXItYeUx4FUkrqj8YDCDDZnPAesnAU7b0Y6QIqwMCGqAnB+1wZDcgPIJK73ZmcF
	 JeO66U6oAKBpmjPJeXGCw+Xyj4vzQvmHc3r5WSgowUDuWoRQgDys7xEmZ8QiQN9eP/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFaQW4uX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431BA606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFaQW4uX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7087C1F000DA;
	Fri, 25 Dec 2026 12:24:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201491;
	bh=HsLelwNcyAjd4zO6s9v5G+ZItFBaeysp2PudQ2RWPJk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KFaQW4uXdLcCzOeKaUXh11PVaMptCoRPqKcQKUbrhRw0DAlMHvZH0E7AXqSPOniIN
	 Uo2P6+lR/kWUGC5RL54PjV09gRSLOZa7TNFOukgmEx3dqxHtQmOJajOhuovM+aa7BN
	 uCQMu7UiRZZ6qnh/R5gQRrXKtR0wrUsktyf9qNHHQGzVo/Uuy7ZkTC/Sh+Udd9XIv6
	 UVjYi5efnO9dJ5eGVvyUgfLf8EkxCcQwMdEyBHzlQlnBIpUPAdbKPHHmXet9ngr/BW
	 HP+AL9cKpuOM1z2jyQ98G3rTNxA/fotW1EdjLhic4Idfk/BNibYJDOUV5SfSTHOC+j
	 5ZZ1h8TnSuQdg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 25 Dec 2026 13:22:12 +0100
Subject: [PATCH mptcp-net v3 08/19] mptcp: keep mapping when flushing the
 join list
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
Message-Id: <20261225-mptcp-cmason-fixes-extract1-v3-8-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2048; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=9zA5SFxvlVIQdITLQU1YwXYku3AcooeEIFXY2NzqgZk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLL1Epqc9Xv+5GUcXtCva1c09Z2bptUSBbP7uS+PvRNvm
 XbqKNfHjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIns+s/IsH6reqCjROD+CRPn
 P+ydMGvj1DOxO8xzL5TweHB9UPBW4WRkePlLeVnqNBNJ1pqt8yfum9bzeqbi+mtnbI78qtfeZ/i
 ChR8A
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

If a passive MP_JOIN subflow gets established while the MPTCP socket is
owned by the user, its map_seq is only initialised when the socket is
released. But data can be received in between: if a mapping is partially
received at that time, its data sequence number is modified. The next
segment with the same DSS option is then considered as invalid, and the
subflow is reset. If the DSS option is not repeated, the next data is
handled as if it was at another position in the stream.

To fix this, do not modify a mapping in use.

This issue has been found by an AI code review agent, while reviewing
the previous commit, and confirmed with a debug patch keeping the MPTCP
socket locked in recvmsg(), and a Packetdrill script: in the meantime,
an MP_JOIN subflow is established, and the first half of a mapping is
received on it. Without this patch, the subflow was reset when receiving
the second half:

  mpj_join_list_partial_map.pkt:34: error handling packet: live packet field tcp_rst: expected: 0 (0x0) vs actual: 1 (0x1)

Fixes: 55b47ca7d808 ("mptcp: fix active subflow finalization")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Since v4: new, for an issue found by a review agent
---
 net/mptcp/protocol.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 7d9415937f7c..fa1e58bd89d6 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1084,7 +1084,9 @@ void mptcp_data_ready(struct sock *sk, struct sock *ssk)
 
 static void mptcp_subflow_joined(struct mptcp_sock *msk, struct sock *ssk)
 {
-	mptcp_subflow_ctx(ssk)->map_seq = READ_ONCE(msk->ack_seq);
+	/* some data can already be mapped if the join has been deferred */
+	if (!mptcp_subflow_ctx(ssk)->map_valid)
+		mptcp_subflow_ctx(ssk)->map_seq = READ_ONCE(msk->ack_seq);
 	msk->allow_infinite_fallback = false;
 	/* an active join is added once fully established, see options.c */
 	if (!mptcp_subflow_ctx(ssk)->request_join)

-- 
2.55.0

