Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485996;
	b=i1Nfiyy/tkDBcmp5iOliufCS7iia/2eZYLWa8/H12g71IiDju6aAFK4ZB9a4o2LCpKvK
	 awaL3DkJWfYp63+PyJaLPUhk6jT6s9A4bPjkmPcydeuo/v2Qcbf8d/yT/pMe8UlueJ+sG
	 1BkvPWa4l5GirFQh9N2F6GFWklxTkU566bFzh+9Hm+M5KcrYy2ELO8hHmhGa7w9c41/FQ
	 UTLYmpMRtKHL4aU86kfb6NB7L2SKkh/9N03yTwLQ97jD09/M7lpbzmp3sjjYeTS5Ku6HH
	 i6pSZ8KDssnvlOkjMfyDEp6hGLcOsW2iHIxrpDbq2be/hAmcpD+ou8XK5c3PfZEAy6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485996;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Y1vxdwBaquP83xeZ034MnduWQipCMsZChkUundsOBno=;
	b=LHD0L1fLS7tDIPF6m0CoUHnUYGbIPH+3NLH+JLX+9om26upslAMjTBIR1LnVOMax6Xur
	 QJrSqZVbrJ52sYk3OW69w6wsQGl+hdaS6Olr+n3OnQgsd72/TA8PkGnbrTbsoZr5Z36Yo
	 AjGYG/26+K+hYwJoaqACc2UmIiwrAoQPN7JhDpuc8/Mz9RUuZd7nG/AT1/ejNkTC8m8AN
	 3oUPM33oxsKVpmJrgHhIz66Gj7zBs2FiR333D8kU1v+ew/+U9cyAKi+etZ4y21s7vztUv
	 Ams0Vpz2XxnEU8dUZGMxXATqsGTbLhGFz0tuSpfUGYsHSCudDcDKspu6caABwuz8Hxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g8tVF8K/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3BF606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:26:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8tVF8K/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31B3E1F000D9;
	Mon, 28 Dec 2026 19:26:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485995;
	bh=Y1vxdwBaquP83xeZ034MnduWQipCMsZChkUundsOBno=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=g8tVF8K/WHt1OGnBu8c+cuUilwbEQwOKCdHOtQ4u5OJXhV2mkq15b/v3C82zAmoz5
	 SPQSmxNgcKTWtpomT2ocaPVonE2NVJRTqYTWQLL0F5QYVetG/n67h6Vcf1CGWpo+KY
	 fklkgpp9c+B5qWf5dlSkuvhZ0vah2DatNM1rzeQRpL1iy6O+2PYHOsyASQHtX+WMSv
	 cyY5BNgQS9SFP1b0yO0D2c80+U55NsukZg3BmHo+5w9Yx3jnsiijggGfW2R5WXrVnD
	 NWxPre0/mSivejrlEc3eOck555Jh5PxkHyj9apyUP032ETP2XCwS+Sj+wmGVMRtHvF
	 N37r6C6TKUKkw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 20:25:54 +0100
Subject: [PATCH mptcp-net v4 12/19] mptcp: don't pass unmapped data before
 a reset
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
Message-Id: <20261228-mptcp-cmason-fixes-extract1-v4-12-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5894; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=OU4LGOBu9hpgqtLpEVtJM05kHBDbUxochT+jtZvyxf4=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNtt9keeb2vDL33CmVe1HKRuu6LN8GvnRz6r24LCzkY
 q5Yq9/ajlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIl8YmL4Z1/hukz5y6VL7Pfl
 Z9nqTL+mmfik7kXXQk2V1K3yamU5WQz/TK4sl3xw4W+Z2/P4igt3r5g9mCGt45XCNm9e0ferUy6
 9YQMA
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

To fix this, drop this data before a reset, including its mapped part:
as it is not acked at the MPTCP level, the peer sends it again on
another subflow, if there is one. The fallback is then tried before
passing this data to the MPTCP socket. If this data is out of order at
the MPTCP level, it is no longer in the queue checked to refuse the
fallback, so refuse it as well. As before, this is not checked when the
MPTCP socket is owned by the user: the data received before might still
be in the backlog.

This issue has been found by an AI code review agent (Clashiko), while
reviewing a patch modifying this reset, and confirmed with a Packetdrill
script: 1000 bytes are received on an MP_JOIN subflow, with a mapping
only covering half of them. Without this patch, all of them could be
read after the reset:

  mpj_data_past_mapping_server.pkt:32: runtime error in read call: Expected result -1 but got 1000 with errno 22 (Invalid argument)

Note for the backports: in v6.1 and older, without mptcp_init_skb(), the
skb has to be removed from the subflow queue, and its map_seq set,
before this check, instead of in __mptcp_move_skb(): the reset purges
this queue, and map_seq is used to find out-of-order data.

Fixes: e32d262c89e2 ("mptcp: handle consistently DSS corruption")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v4: commit msg: mention that the order is not checked when
    the MPTCP socket is owned by the user. (Clashiko)
Changes in v3: commit msg: map_seq in the note for the backports.
    (Clashiko)
Changes in v2: commit msg: the mapped part is dropped too (Clashiko),
    and clearer note for the backports.
Since v4: new, for an issue spotted by Clashiko

Note: no Packetdrill test for that: it triggers the
DEBUG_NET_WARN_ON_ONCE() in __mptcp_move_skbs_from_subflow().

Note (Clashiko): this warning is not new, and only with DEBUG_NET: kept
on purpose, to notice such cases during the development.

Note (Clashiko): when the MPTCP socket is owned by the user, a fallback
is still possible with out-of-order data. This is not new either, and
theoretical with a single subflow: some data has to be dropped just
before by the MPTCP socket, because its backlog or its receive buffer is
over the limit.

Note (Clashiko): the reset is sent without a specific reason. This is
not new, and improved by a patch for mptcp-next: "mptcp: set the reset
reason on DSS corruption".

Note (Clashiko): after a fallback, the end of the mapping is not updated
when a FIN comes with the unmapped data. Not new, and fixed by "mptcp:
fallback: map the data past its mapping", to be sent later.

Note (Sashiko): if the subflow is already closed, there is nothing to
reset, and its next data is still processed. This is harmless: here, it
is closed after having received all the data of the MPTCP connection.
Only a misbehaving peer can send more data after that: it is ignored
with a patch for mptcp-next: "mptcp: drop skbs beyond the DATA_FIN".
---
 net/mptcp/protocol.c | 29 ++++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index db4f31f8ffed..af757fec53a2 100644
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

