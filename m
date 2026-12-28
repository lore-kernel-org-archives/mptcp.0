Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485992;
	b=YUG2FWrfufeeBZiHGnAG8w/k4IGHeE6zCW3UD7ZX7xPqoj8LEMCsF7X1T3mqJgIVvfQ+
	 nIyqWaDIxZbbYi4yRZU3TuXtC3Nlicbav/3epyNZjTvOCUdI7P47VHxE60X7dwkRGQvbs
	 T+QkBMEQ5k4P43kJOJ/kYyw0ZyadkacemBGIaSBoo/pPquo38yOOTMGlqrT3bFL6wE5fS
	 4ntOI7aKObuZEDrAogNHmYkqxMSwraZhax9B/MpuUBVREH5oJJiaBQ0oyTrbM3K8mbQrj
	 w7mKm8JIacBPlsZf27JRu4C6cKU7nN+M4MM7f7yZDn5R7B9OOJ9SjeDbMZyGCg48W0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485992;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HsLelwNcyAjd4zO6s9v5G+ZItFBaeysp2PudQ2RWPJk=;
	b=nORLbQBiXOyKh3jRpgyTkM8X0OBz+ssQD4ro30uO56YI20thdybllFPWHsne4u9A7+pr
	 vGQeNkXezTV0pqJMLIuuJGVym4aFfZ28AKf52z+lpM3k7B6rryRQZb0QPDDz120SF25xx
	 7RVq1HJBHu1XK+FB+pBKtSkFGU9KpmyQGJtfkkavZBsZLT5DGsP7xfX8iO/0FUkhymdhJ
	 PjmHv6D8m8I9SObKGYDSKUv/yyn3xHCbht4hY5pWu4RmrmhB1lpbNx4EZJURmmYKAiKSc
	 hstPBEccXwf6iZ3mkR5teA3CfwUQufpd+Ix6uPC1h6Fbrln9ZW0VM3FuF4ASjUzdKFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jb51hkGB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B94606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jb51hkGB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C18E71F008B5;
	Mon, 28 Dec 2026 19:26:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485992;
	bh=HsLelwNcyAjd4zO6s9v5G+ZItFBaeysp2PudQ2RWPJk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Jb51hkGB2QLAE2yn95YauXkf/Ua6BhI82Jk/f3BfZKNdOgREpdaPNcK/tjQ/JjxTv
	 SaF+42YHHXKJiClxXmUO37n8IGntamRHTfriPjqalJYXDaDf4axLAqzxFpvMfBvanr
	 uXbZRiyT5FjnNs1yb9b3K2t63gMuYbd0c0xohdY94F/Ti7jHnVsWv8oWI3jICP+ZoW
	 UAUurFhCSgx0kOfg7Vf35ujD4pYZrF1EpVP7DkRGG707dPxZinRj5yMBLSi/pmoIep
	 Nq0oztWaopO6kq0T2mpsFRJZXtYVfGKY9Ry/UtFWkA6A967lSdtUb+7QfWOKXlzglR
	 F7DkNa5sRaAlg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 20:25:50 +0100
Subject: [PATCH mptcp-net v4 08/19] mptcp: keep mapping when flushing the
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
Message-Id: <20261228-mptcp-cmason-fixes-extract1-v4-8-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2048; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=9zA5SFxvlVIQdITLQU1YwXYku3AcooeEIFXY2NzqgZk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNtl+//vTyuY3uM7fZiM28eUn+7UbZNbrOd+7XODPPW
 HRSN+bg/45SFgYxLgZZMUUW6bbI/JnPq3hLvPwsYOawMoEMYeDiFICJbE1lZFiyzOrQtHmpE5LK
 tNLVp5t+Ub5h5RQ52+cBY+sO1UzR7heMDEcm1f2Rt8qpazc16WWIjLvsnLP7ZoDbtNKgvYuKv+n
 ZsQAA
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

