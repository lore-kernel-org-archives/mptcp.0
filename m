Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943346;
	b=D1iD0lj7htoezTfe0FtLyPmY//6EpQHRZTVSOzi622X/grbbaQPTMMPlDp73VpFzI20q
	 mFf2GtrNwwYSypRPP6Jd/9ATgb6NtCV1tRDEPN5gWuHAEnLtBXxwrmatgr6m75FzIXBGG
	 lVeRrFmKY43sZdFdplECRzaxgu15YPjr0XGnUA13Pak37BKBuMA6keyMFevIKaXp9kLuk
	 N3RmQ9PhesNU0drpzG22hC4YitSwILvnxlCEyuyYr7X8G+rDF8LuxKUuFYtTCmDtqUJrB
	 16pTpKCeIF2bh4n3Hxww9xiFoU+vodrZV73qyn17ON7VF2SYITlfp40w7BtS9NG/4FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943346;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kiiSV4cn3FVhFlpl3biZFcncKHkp/ppEvHY2Y+Z5Sqk=;
	b=KEPpnk+ojVb2L6olBBklm24JZChFUsZYFTzVIFknFEtApprl7yzgafjVdLzfnWCB5mBI
	 S8kOCDN9mf0qiWcdgPiXCOYqAIEyYp91RNHdAcSAxCXjbOS1DLwEojQn8MGNHV7fVpSDc
	 xNtoIdwQ2PiGVEFfnpzGMXREitK9RBZ4IajD0VEVDwnCtTWPihmoJNHu2VLXXuspNWzJx
	 5Zb6a8VZevEE1oGO5DgA3qZKykG8myjBFreEpLIjOstTGLOUv42phlTSy7zisRj0ebkCy
	 gszd/f4rDUtjCgXXVO/tXHfinmXVHUzi6QqKtQY9+XsZWexdoPM4fsnhwMKR5gyPk+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTYtX30j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD17D606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 12:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTYtX30j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45DB81F000E4;
	Tue, 22 Dec 2026 12:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943346;
	bh=kiiSV4cn3FVhFlpl3biZFcncKHkp/ppEvHY2Y+Z5Sqk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=iTYtX30jtq1GH5+ELPII8ns+pggKkaOyBKzmilLv0DZj/q7AbNvwKwTOFlvf6Px1n
	 RDrVgaMxaWiQhg4frVF0P8qMEea/XGJo2pHA7jwdfTVVfjR9AG+jCcf8dfecFcy0It
	 BEp5Qi+OOmAjcRL8uOYsvb6UJZFdDz+WHYeHCPb1Yz/eeNgvGoXPRHzmGAoGjhGSuK
	 epDizHVeYy247pqq4UjvRZSJVuT/vjBhTePyy+r1l2xSaNx9NPt4n5FRxy+FTFqbOw
	 FKLIrXA/8lzvEmsNXhomr20EbKjW0sH0mujlKwV0RwMI0dtaI+d0n4Qn6XSwWo7bHg
	 bCBfJWVKo7xFA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 13:41:33 +0100
Subject: [PATCH mptcp-net 06/13] mptcp: keep mapping when flushing the join
 list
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
Message-Id: <20261222-mptcp-cmason-fixes-extract1-v1-6-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2048; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=4wqNDygOc2KlnTHApLb7aPucp5xeDQoS3BUg13jz7xM=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1ClSq5HLt0zz/buK4e+9NSmDOD/vJtlVnn/GzxxXOT
 vpRz/W7o4SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCIrJBn+l1b6JjD7Ti3hLn8o
 HCsi+9KsPtrnWOiuGzo618u+RMlbMPzYZJf8752W19qpTodFphezTPDtvpth/v3st42Slya1zuU
 EAA==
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
index 38e17fbc1bd9..40fd5c8e83dc 100644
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

