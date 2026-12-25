Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201495;
	b=KcTAQh4RpEd/L2uzUHXUa1Xd7figrJvQVxoYoDnoHVFgT+XZoatfLXqxXWC0GednI2Ly
	 rUZgEU9G3fB6ooGJJMTUesAKh3Jb4ci7A0cgqGbZg/bfb3nutAYzdoFwEejI1QjMqUyeb
	 ZcQROHws1UMhh/OsiBs85sf2i3WxPDryghNa+k1UDNrsoPhL3DtOznos8CfCHj4e55gVl
	 y5HPzs9KabplhVq5HPPiaUnpHCQPq4cF5gRN7xb2Nbbl5oD0WW4jXgrQcNo88PbjgkoR3
	 /ZdSN/5yfX2HFyTXHBpo8ciQbduOxfw6eLR0dCO1Z34uFi8szn+WfOXgvSbOTbr5cew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201495;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=b6Mr96URsgwaGJSCbpLYPdvRXrqMoHAJq387ma+RqFU=;
	b=CTwHEQLBIcPagVqMpTiffHFO8VQWE+vCGt0PX6FzBpkkCi5+xcWixhif3AuFXoVs77ML
	 GhVf0JBl6z7CGo+TmD/3wbTDrS+ihKSm0GVv+FbkGexjaa5kLOJk1hHjfMEfM81s0AECs
	 ijO1SAAI9OezObs7NnpVZ2wwirmLWOl4i06Dp1iMiO7rVVbddqTHxkgbVZ93zHTiQu3gm
	 n4BXwFV8BG8r4kNLIqHDLVgmfAaqHp2CUpJYEECDEA5U+ib847gYWpGklXNlbagRiKvQL
	 XwuQEyeLHNMNJO7DS2RV4gOZsTaXfRFiP5rfQW3w5NDELY0VYWkMtoyyhe0uuCVLvAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JoFzvARS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 961F4606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JoFzvARS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1AC11F000DC;
	Fri, 25 Dec 2026 12:24:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201495;
	bh=b6Mr96URsgwaGJSCbpLYPdvRXrqMoHAJq387ma+RqFU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JoFzvARS/kd0Eg3xXnVh8jLWNa26WLOPaz1bTQHKCBznA62w6ZNMSS8MVUNnZVVSZ
	 RgM/X/mycf6tPYPYYdsq8MSt2Pegdyjiaah61kP+/0cOIo5/W5sLXfvRpwYu7+2FMO
	 9rEBSx3/oq7R4DuEMoB5h3B5baUuDRtd6yxO5tpM61tdES33xAnQic53bC3ux3Yzkf
	 fM3udFsuDaqFdyyOLnMwCBgyakIOqomNcDBFBliRtopBxP8ooQeJ7kGMkQ6PpFmx1n
	 6FVqM1b+g8BdmqpwEY0KJRSHuQI80QO17UmMLX4M1KeYM9RKPfZFdj3Ex7UGSLpszv
	 nS2gzL0Fxq2tA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 25 Dec 2026 13:22:16 +0100
Subject: [PATCH mptcp-net v3 12/19] mptcp: don't pass unmapped data before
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
Message-Id: <20261225-mptcp-cmason-fixes-extract1-v3-12-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5284; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=CxekqaBwm1z4b+mbegnE9BaFUpI0Bvayl+yfv4OOIT8=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLL1Elp7+QqPf/xd5Lqyb06nml77Ae6Ytf9X3NdxWP+qb
 3FYghRDRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwETMBBgZZv6x1ZB6PZVXudv/
 /H/GiLuRyv5vBI0qWH9tnbdUec+xNYwMVxvb1ymYn3uybZ2P4Yn2Uqf4C0FqOzboM884cePIrHP
 ajAA=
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
fallback, so refuse it as well.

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
theoretical with a single subflow: some data has to be dropped at the
same time, because the backlog is over its limit.

Note (Clashiko): after a fallback, the end of the mapping is not updated
when a FIN comes with the unmapped data. Not new, and fixed by "mptcp:
fallback: map the data past its mapping", to be sent later.

Note (Sashiko): if the subflow is already closed, there is nothing to
reset, and its next data is still processed. This is harmless: here, it
is closed after having received all the data of the MPTCP connection.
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

