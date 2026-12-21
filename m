Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877433;
	b=2uSlXDrPChhR9D3WxMe+q72bl2LCs7Pd9Mbp04jFawRby2oGGG9ihegtj203apJqXg+n
	 DTJYHfvsr5DD1QUGvwb+iuzOW2ffCyO7aMTxUnV928sH+f7E0MhHGHGCw1nxOHBkWes2p
	 G+DESUNNdj6L8DBEnEeWfrYv95jMNDxjoTNMFDWYSynJhu+lfRqGG/NT9ZnGQr55YTGJv
	 3m2506NyrDogSa47xhqw3FeXQl1t7C6d39uikzyW+MoBJAkwkeSAuj/qx0uQ4K7R3sq6j
	 +20q3nKU7HMWYhzUfLYCFT8m3Xvmb0tFM2XqiZjjDRQulg67A2WjYMPKXyccfOlsvgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877433;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1cKrd10U2hnZMlNbmigEKZqEjMr1mKiZ0AbqEsdK8h4=;
	b=lNEnAazrLa0sGDOaN6Iuwb5OOr+T9lUCziPovzg8JE8pB6eH/Op2SXrBVpucMjFiPN0B
	 nZ9JALK2QmOQ/7iHXO818CuHWlKaMwo8oZ/CcMr7qAxHkYSL8FepnfNZxgI5aI9W4VA5y
	 TMNmp9/WOfKR2ASD73C+Uk74ZJx96Vj8khjgPyAZ203GSDgMycNH+0cum8zuBFmY4U51W
	 bRd8sF6d1F97U/gAHNwtuQEiicAoBczogKzF6WS7U+Sy1LOhoUg37jE1oReuXlvOFDT5e
	 weuM96qwAP1aVmSGVrQc7XjXRahd+TNt4wGc4i75/XwTau3KvfZ+EsQszs1jni7G3Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hs6RZDKG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310F7606B862
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 18:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hs6RZDKG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51FC21F000D9;
	Mon, 21 Dec 2026 18:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877433;
	bh=1cKrd10U2hnZMlNbmigEKZqEjMr1mKiZ0AbqEsdK8h4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Hs6RZDKGOdcLrp2ZROaeZqCOd++Srj8oyHxXXhyOm5F6CnAreFgAuJWSvIubWkjFY
	 0kE//sI1qImWJXLzb8KKU4h+i8DAl6khvHqhdXJzVbNjczoNtDCl7UkXchXuMfXFAq
	 XLOCfCekRwtFhUajjWjocrIUcAY51DnNgVYnGLC2A7V7gLtNOkGFfRE9PKXnEw8IqG
	 ONOl+UPMo+1ZP9AMj+AfmeFsUISWq64TctHbDdi/SecQXwXg3cVX/mk7i8ERhNjfBG
	 75bOMpW7SBxueg74zNKv+5nqz1EOadDYb/judgZQG+vpY3LDrq4kRSKDlUnsW+Uxko
	 yPXkMFYtdxyrQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 19:23:35 +0100
Subject: [PATCH mptcp-next v6 7/8] mptcp: pm: kernel: no RM_ADDR after a
 disconnect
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
Message-Id: <20261221-mptcp-reset-mpj-early-v6-7-da404548d8e1@kernel.org>
References: <20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1@kernel.org>
In-Reply-To: <20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3355; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=Eja5CyDk3CxSm3XT4lgBahCokS0igovFvpmY3vzfJCw=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI189avSQvrKUhY8sgu1+Ou+d+AmD4N2aDo97POfZ4hz
 rrHjZezo5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCK7jjP8lfv8v/3R4iuTDv6P
 DBbgillZFKA7SZTn1+6Llgp1HtrXZjAyLN/RuFZNNN/mZ5TH1a/hSdN33PZm3tXy2+337wW19mu
 ceQE=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When an endpoint is being removed, a connection can be disconnected by
its application while the in-kernel PM is waiting for the msk lock. An
RM_ADDR was then queued on a closed connection, to be sent with the next
one if the socket is reused. When it is for the ID 0, the peer closes
the initial subflow of this new connection, which cannot continue
without other subflows.

Once the lock is held, check again that the connection is still fully
established. The other loops are not modified: they don't queue any
RM_ADDR on a closed connection, and the impact on the next one is
limited, e.g. the endpoint linked to its initial subflow is not marked
as used.

This race has been found by an AI code review agent (Sashiko). It has
been reproduced by adding a delay before taking the lock: the data sent
on the next connection were not received by the peer. With Packetdrill,
the RM_ADDR was seen in the 3rd ACK of the next connection:

  script packet:  1.043428 . 1:1(0) ack 1 <mp_capable v1 flags: |H| sender_key: 13266890146510850771 receiver_key: 4>
  actual packet:  1.043356 . 1:1(0) ack 1 win 1050 <mp_capable v1 flags: |H| sender_key: 13266890146510850771 receiver_key: 4,remove_address address_id:[0]>

Note for the backports: without the previous commit ("mptcp: pm: kernel:
skip not fully established msk"), the connections not fully established
yet are then also skipped by these two loops, which is fine. In v6.12
and older, there are conflicts because of renamed helpers, and in v6.6
and older, this code is in pm_netlink.c: the new check simply has to be
added after lock_sock().

Fixes: b29fcfb54cd7 ("mptcp: full disconnect implementation")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v6: new, for an issue spotted by Sashiko, while reviewing the previous
    patch.
---
 net/mptcp/pm_kernel.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 2d430f89a2f7..caed4bcdfc3c 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -1117,6 +1117,10 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
 			goto next;
 
 		lock_sock(sk);
+		/* disconnected in the meantime: not for the next connection */
+		if (!READ_ONCE(msk->fully_established))
+			goto unlock;
+
 		remove_subflow = mptcp_pm_has_subflow_saddr(msk, addr);
 		mptcp_pm_remove_announced(msk, addr, remove_subflow &&
 					  !(entry->flags & MPTCP_PM_ADDR_FLAG_IMPLICIT));
@@ -1134,6 +1138,7 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
 
 		if (msk->mpc_endpoint_id == entry->addr.id)
 			msk->mpc_endpoint_id = 0;
+unlock:
 		release_sock(sk);
 
 next:
@@ -1169,6 +1174,10 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
 			goto next;
 
 		lock_sock(sk);
+		/* disconnected in the meantime: not for the next connection */
+		if (!READ_ONCE(msk->fully_established))
+			goto unlock;
+
 		/* Drop a possibly pending ADD_ADDR for this address. */
 		anno_addr = msk_local;
 		anno_addr.port = 0;
@@ -1180,6 +1189,7 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
 		mptcp_pm_rm_subflow(msk, &list);
 		__mark_subflow_endp_available(msk, 0);
 		spin_unlock_bh(&msk->pm.lock);
+unlock:
 		release_sock(sk);
 
 next:

-- 
2.55.0

