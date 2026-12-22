Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943350;
	b=bpB6fec4WegwdvnEZFMTLMv2eWzwVoIz+vYA+Vn8XiDS5tA5+MeBAsfYDXViuF/8ziC3
	 kxOdLWE6vsRN+vjV1wWqrACjqBJH+wnPhV+zWPoSwHPBHIGOSG+6kGXsGNhj+8Ng6G0uC
	 zKDy9900w4vZtHzLEyqitNNCvf9wM3EU31pgbzuMT70v/XQPjb1RuzcIneJrFnvY7MUiD
	 2dbMlZh5tmWUmy5Vz7lCilCUOKvgJh5Di55LMmJizvQevp6BdB/9TXiQC9oUrPmWcLAcz
	 yVXzhkaj0lbOt8jYIlGhlpyL3eOuFcYorcIAacEKiG7nLGtgRzIss/KwDZ0LrBW3ieA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943350;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=huVBRhVJyANUkJQzs+c6PrffaXprYSv2BMK+BtFcg4Q=;
	b=RmAMDz0Gnft8pbVRMd8AjafKzBr0TW34iKtL1xNATa40O5X6Fitfw+RiFr+hxOLdAUbS
	 NUD/yi1JKMI9ANQ+GAqhfhCLPLhq/TVhiM/e2PeeBez/fFJW85Aj7no9MZYXzl8Lcz7sZ
	 /ecZKSaVYtHUQBlYPZFXeSxo9RqqjdBuxpfeAZWO2ACNWU45nuGLwS04hd4FY9ysOvSip
	 Mx0mGRdvj9YKoYgIT6envCOh0vTGXQyC0kvL7P5RU+oDxqoBadu60lbDH4O774q5XZ6If
	 o/IGqoqA31ogxhJ0dwQliYhVtQRq/+qxSsqebDRhfIwEYP46H7RcvEW7b4kp4G2NCBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5qTv9mF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4D7606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 12:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5qTv9mF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B66AE1F000DC;
	Tue, 22 Dec 2026 12:42:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943350;
	bh=huVBRhVJyANUkJQzs+c6PrffaXprYSv2BMK+BtFcg4Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=B5qTv9mFWlPg9uPc0LCBRVStMtp649s1AGslPossVG8/ZvaFFo/E4MlGffFczZ9/e
	 vwBw48ABVdMaSQOF5DjmuKVnBH0gEZyMlOgQIBzK3azoulF/DuZG8+TZkFPDhGnind
	 xpwmL+mdtQjwcDrZmQl+38YLyzwxHlPKjuiU1Ybdyr+Xapi0aP5ez2hE+Q1P5kdJoe
	 dSUJtYqr347fDH7PRei6gvcRGpYO/4VViORC+3jRESkzzwBrddJQCW/TM1rQK1vo7U
	 4anonxlQ16jegVz62f179c5EPBNaS1e0ekIGPJXH2PmJXvtUL9OJYnqSvnl7LYboqq
	 fruuUMbV3QFEQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 13:41:37 +0100
Subject: [PATCH mptcp-net 10/13] mptcp: don't pass unmapped data before a
 reset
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
Message-Id: <20261222-mptcp-cmason-fixes-extract1-v1-10-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4216; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=+N8ZfTWTGJf0XKi31N3PFBkODQEy2AM9zBW8hqBVMIg=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1CtQ3HYs+IH5N5t0d66NesdO3Fq3lqD9u9OfIb5mFM
 2NvClVe6ihlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZjIVQGGX0yTLkre9Nt9jWnj
 GYek3T08E7tfX8+ROvNnElN/etBZ5geMDJ9CXFunCESa8aaurbzRZz4huviUw5Juld/i3zncOAs
 n8AMA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When received data goes past the end of its mapping, the connection
falls back to TCP, or the subflow is reset when a fallback is not
possible, e.g. on an MP_JOIN subflow. But this data has already been
passed to the MPTCP socket before this reset: the unmapped part has been
handled as if it was following the mapped one, and acked, while its data
sequence number is not known.

This can happen when a middlebox drops the MPTCP options of some
segments: TCP can merge them with the previous one, e.g. while waiting
for a missing segment, as a mapping can cover several segments. With
several subflows, the data of the next segments is not always contiguous
at the MPTCP level. The application then reads this data at the wrong
place, and the right one is dropped as old data when it is received
later, on another subflow.

To fix this, drop this data before a reset: as it is not acked at the
MPTCP level, the peer sends it again on another subflow. The fallback is
then tried before passing this data to the MPTCP socket. If this data is
out of order at the MPTCP level, it is no longer in the queue checked to
refuse the fallback, so refuse it as well. On older kernels, before
v6.18, this data has to be removed from the subflow queue before the
reset, which purges it.

This issue has been found by an AI code review agent (Clashiko), while
reviewing a patch modifying this reset, and confirmed with a Packetdrill
script: 1000 bytes are received on an MP_JOIN subflow, with a mapping
only covering half of them. Without this patch, all of them could be
read after the reset:

  mpj_data_past_mapping_server.pkt:32: runtime error in read call: Expected result -1 but got 1000 with errno 22 (Invalid argument)

Fixes: e32d262c89e2 ("mptcp: handle consistently DSS corruption")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Since v4: new, for an issue spotted by Clashiko

Note: no Packetdrill test for that: it triggers the
DEBUG_NET_WARN_ON_ONCE() in __mptcp_move_skbs_from_subflow().

Note (Sashiko): the mapped part of this data is dropped too: the peer
sends it again, except if the connection is closed because no subflow is
left.
---
 net/mptcp/protocol.c | 29 ++++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 92bd78e5575d..aeae6128811b 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -745,9 +745,10 @@ static void mptcp_check_data_fin(struct sock *sk)
 	}
 }
 
-static void mptcp_dss_corruption(struct mptcp_sock *msk, struct sock *ssk)
+static void mptcp_dss_corruption(struct mptcp_sock *msk, struct sock *ssk,
+				 bool ooo)
 {
-	if (!mptcp_try_fallback(ssk, MPTCP_MIB_DSSCORRUPTIONFALLBACK)) {
+	if (ooo || !mptcp_try_fallback(ssk, MPTCP_MIB_DSSCORRUPTIONFALLBACK)) {
 		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_DSSCORRUPTIONRESET);
 		mptcp_subflow_reset(ssk);
 	}
@@ -843,6 +844,21 @@ static bool __mptcp_move_skbs_from_subflow(struct mptcp_sock *msk,
 			size_t len = skb->len - offset;
 
 			mptcp_init_skb(ssk, skb, offset, len);
+			seq += len;
+
+			if (unlikely(map_remaining < len)) {
+				bool ooo = own_msk &&
+					   after64(MPTCP_SKB_CB(skb)->map_seq,
+						   msk->ack_seq);
+
+				DEBUG_NET_WARN_ON_ONCE(1);
+				mptcp_dss_corruption(msk, ssk, ooo);
+				/* reset: don't pass unmapped data */
+				if (!__mptcp_check_fallback(msk)) {
+					kfree_skb(skb);
+					goto next;
+				}
+			}
 
 			if (own_msk) {
 				mptcp_subflow_lend_fwdmem(subflow, skb);
@@ -850,21 +866,16 @@ static bool __mptcp_move_skbs_from_subflow(struct mptcp_sock *msk,
 			} else {
 				__mptcp_add_backlog(sk, subflow, skb);
 			}
-			seq += len;
-
-			if (unlikely(map_remaining < len)) {
-				DEBUG_NET_WARN_ON_ONCE(1);
-				mptcp_dss_corruption(msk, ssk);
-			}
 		} else {
 			sk_eat_skb(ssk, skb);
 
 			if (unlikely(!fin)) {
 				DEBUG_NET_WARN_ON_ONCE(1);
-				mptcp_dss_corruption(msk, ssk);
+				mptcp_dss_corruption(msk, ssk, false);
 			}
 		}
 
+next:
 		WRITE_ONCE(tp->copied_seq, seq);
 		more_data_avail = mptcp_subflow_data_available(ssk);
 

-- 
2.55.0

