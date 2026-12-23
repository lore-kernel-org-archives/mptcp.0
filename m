Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044076;
	b=a6jneVs7pT25y/t8r8kE0bcT0cXRktKr7mu2QoR3LHyF/FQFm42CG2+cgNdakvdQSezT
	 Oxmj8w4lxIXR9SUkTkCDe4jntEfvEK9aJtKPaa94ZVa/2KiYv2MHBL0EzpqE4iXd07bVl
	 n0slN8Or+S9ORLamYo3VuZydyZaXLZulOxTlMn/TIXePxbAVf6jde4Vw0hGyjfduf1G0Y
	 Ak9lSwf5GJhzTldj5FjW2VwASXwDzMsPHv2CW+Bw7uys0D2Z4D/9EoOk5t72+OOEnXOY4
	 8zfaGirt6sCAGxWC9OOnfHaCyCqvIEi1bcAJqh41dwqpdYiyzXDdNANSc5EmsiV6ESg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044076;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AVkigkr4084HAYR4ZIWg5XIHB3G7yp0o5lKp6LFjntE=;
	b=0LlUC22tuH/Px2/L9m3E0IL65QXPBFZun8MSALn3SSef/euE0DgNsQTZ8aE1f0W8fv4O
	 yMblc2fZpaA9O49oSk5lXzqzGD+1xlg3V+KX3Ye0qBKgigKhYArCc0VBcy+6dXBwxSb8b
	 LgQl0Th/wp3I9dbl1m+ESsQ0jFgEPHx/KnZrxS7zJ+vXMfN8GZNWYqcnR58j/ze34oPW/
	 fcb6Lu5ihGx66O5iRAFnLy3oqcuTkqRs5Jn+oeNEOIMRAijyXzgYvfjShSEf6pzDK0BOH
	 mhMZmlwps2eE10/OCOLYdZwf2SYNxvMyCqOJUmaIl0/NJfYkYGy5LO0pIdU4xhZ8zUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4qummSO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA11C606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 16:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4qummSO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40C8D1F000D9;
	Wed, 23 Dec 2026 16:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044076;
	bh=AVkigkr4084HAYR4ZIWg5XIHB3G7yp0o5lKp6LFjntE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=J4qummSOM/u9QQs/oC1FdPeJ1/HDodqRE8eLX26jLU8Ys4XgnsDYiOBA6fdJUJCgM
	 u1ycl6flM0P8Eo5Q3syytYNNN2MqPoSqvGkF5SSLnrl2wyz9TY8P9FvkIiLRfYnR/5
	 Ql0rf6u7EJVpla12rilXRmKwCidbu+096QPsLrEWyydnUWUf0JRo50RLL+5UQB2Cqf
	 YWRdWS1uJW/qDJ13c6kbY1T9dCe9+yxbtu2UorFbmEVj4pQM6YiEynM9Gwgvfz6pmF
	 tPErz/rvnk4ZB9BLRWiLZAjusBg/55k0PHAbWfoihwUJHXnlRgO6h1fqjuM9h9cyWa
	 yLp5DyortXoWg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 17:40:34 +0100
Subject: [PATCH mptcp-net v2 11/16] mptcp: don't pass unmapped data before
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
Message-Id: <20261223-mptcp-cmason-fixes-extract1-v2-11-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5131; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=U1M3xs1N9u6qmugXepVLSEMN4vVPE9posAKwOeyk3Yc=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1f87VWRr2/Xjyzv77m8QueXlPme65cidz+t9XXC9Z1
 TfsytVK6ChlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZjIx3RGhi9eDyM2JzCWeuQf
 bTfwtr6tyS8T9ljicaBA5WSNZar+kowMu1cprTuW8/RE57VjrEu6JSZN3swcNmV/feNyW/nZr6c
 JsAIA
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
skb has to be removed from the subflow queue before this check, instead
of in __mptcp_move_skb(): the reset purges this queue.

Fixes: e32d262c89e2 ("mptcp: handle consistently DSS corruption")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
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

