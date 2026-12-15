Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358392;
	b=Rg/lVl2jw2cBntYb+ivKRHpzekivf0ddbRpikbAAdxcA2lRCzeQXHXbl7EGSZok60atQ
	 xNh/YoKBBRAx8Rt2vFZbAqNrD0I4rkzMl6YzPbmYSXjYLqyJ2/rxGfljKfiTd9WBnyIAh
	 7MS+Ls3ibuMvR7uvFeoccut0x/MNevaazHOHVJeGZ4wOQytBzuXEhpfl++hr/PMMg7mrC
	 ET/xOrAPJZXABtkeKCokUtVvARVe6KNsHPMRq16OYUo4cK0XPbWkHcnz/U6GIDoAK8Gnn
	 Rk+S2uFmjTlrGb6lAmV+VOy+0pDyjP6lluHO1Sg49eNuNhAQZcD7NIjZwmsmC3U4hTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358392;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=05FUQzPW3uoT+2rGVHXimNAI8DxJNGenZnHAAFpCKRc=;
	b=YJgpgILnl5XnmMg9fDPe2MxWCjXrcVdDvGORK59gvYW1VeEI43oFSgvPx4dkedDmiMt0
	 QerFKA7YDs47vx5jxoOT2mKvVbq/fj2h0gH/UgUDNXt9lnzxtkbOuuPjtswAM5/59rexw
	 ++fOe1xWSYRgpYIjpmbgz54731ZroD8PVIdsxAtgyuqX0hK8ZqnN9LITMaJYTBArMJntP
	 75/op5sBOPCRuWlWtXEUj37p8RZ50fSGXSmdWafQoN/ZkKmaqbN2FH/gYoJzK5QPkZUel
	 0YJ88vIM48ODKBfxcyPUvqXnsUBbZdza9kl6p1YV0AVwSAutVKNNMfOJxbw0o3vAsDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VydzHv63;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776D8606A324
	for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 18:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VydzHv63
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D12331F01564;
	Tue, 15 Dec 2026 18:13:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358392;
	bh=05FUQzPW3uoT+2rGVHXimNAI8DxJNGenZnHAAFpCKRc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VydzHv63Yz6Zq2A2vWHVJjgDoBeDKqioEKSChahmpf4v4bJHGnd/L10OJw5CM9ER5
	 DC50f1mgnnFaSApZRYr+sjvrO/cNICTiy/OQGCZLO4k5d5rTFcOQZ03cU+z5LcxxYK
	 W/JXHlCJmwSdrbOJzixQJna4AceHIod5UoYHmGa0f4Sx7HmJ5fin88eNr2WOXKmbWj
	 AmPIKFW9FkT1IrcMQKM+9qMliASGG7gfJYjDy6wJe0lfhwjUFxqghKMMyDVyYIXKQj
	 NeaBh6a16RSZvzthrqhxia6o8k7QnIt2hYBtBwV0gOGCEETN13KLEZmIGz/ZVDURzN
	 oBdw1oZvV7IcA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 15 Dec 2026 19:12:59 +0100
Subject: [PATCH mptcp-next v4 1/3] mptcp: options: use a dedicated bit for
 csum reqd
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
Message-Id: <20261215-mptcp-mib-inval-opt-v4-1-4ed301edbdd9@kernel.org>
References: <20261215-mptcp-mib-inval-opt-v4-0-4ed301edbdd9@kernel.org>
In-Reply-To: <20261215-mptcp-mib-inval-opt-v4-0-4ed301edbdd9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6329; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=wkS7MEGrIJTWd+cVGYGQzGZUTiS9BLgfCLven9K9QmU=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVm43aLsjtr1Q0s6vRa2fgPrUwPHOf3cZnHs0r7gTLT
 H2Xmfq/o5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCK7JBj+cH76Vm11crb6K92W
 kHqBTs0njyxt7lY5T01h9bc3MfjdzciwfbaH88zQ9TuqGi5um7nKusXnzouqc8H9rAXc8coz1pa
 wAQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Instead of mixing that with suboptions: that's the only non-suboptions
that is present in the 'suboptions' field.

This even cause a workaround with OPTIONS_MPTCP_DSS to exclude this
non-suboptions when checking which other ones are set.

Move it to a dedicated free bit, and adapt the corresponding code.

This is clearer like that.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/options.c  | 25 ++++++++++++-------------
 net/mptcp/protocol.c |  2 +-
 net/mptcp/protocol.h |  6 ++----
 net/mptcp/subflow.c  |  2 +-
 4 files changed, 16 insertions(+), 19 deletions(-)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 9964e049a12f..69b6c421669e 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -98,9 +98,8 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 		 * In other words, the only way for checksums not to be used
 		 * is if both hosts in their SYNs set A=0."
 		 */
-		if ((flags & MPTCP_CAP_CHECKSUM_REQD) &&
-		    opsize < TCPOLEN_MPTCP_MPC_ACK_DATA)
-			mp_opt->suboptions |= OPTION_MPTCP_CSUMREQD;
+		mp_opt->csum_reqd = (flags & MPTCP_CAP_CHECKSUM_REQD) &&
+				    opsize < TCPOLEN_MPTCP_MPC_ACK_DATA;
 
 		mp_opt->deny_join_id0 = !!(flags & MPTCP_CAP_DENY_JOIN_ID0);
 
@@ -127,7 +126,7 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 		}
 		if (opsize == TCPOLEN_MPTCP_MPC_ACK_DATA_CSUM) {
 			mp_opt->csum = get_unaligned((__force __sum16 *)ptr);
-			mp_opt->suboptions |= OPTION_MPTCP_CSUMREQD;
+			mp_opt->csum_reqd = 1;
 			ptr += 2;
 		}
 		pr_debug("MP_CAPABLE version=%x, flags=%x, optlen=%d sndr=%llu, rcvr=%llu len=%d csum=%u\n",
@@ -259,22 +258,22 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 			ptr += 2;
 
 			if (opsize == expected_opsize + TCPOLEN_MPTCP_DSS_CHECKSUM) {
-				mp_opt->suboptions |= OPTION_MPTCP_CSUMREQD;
 				mp_opt->csum = get_unaligned((__force __sum16 *)ptr);
+				mp_opt->csum_reqd = 1;
 				ptr += 2;
 			}
 
 			pr_debug("data_seq=%llu subflow_seq=%u data_len=%u csum=%d:%u\n",
 				 mp_opt->data_seq, mp_opt->subflow_seq,
-				 mp_opt->data_len, !!(mp_opt->suboptions & OPTION_MPTCP_CSUMREQD),
-				 (mp_opt->suboptions & OPTION_MPTCP_CSUMREQD) ? mp_opt->csum : 0);
+				 mp_opt->data_len, mp_opt->csum_reqd,
+				 mp_opt->csum_reqd ? mp_opt->csum : 0);
 		}
 
 		break;
 
 	case MPTCPOPT_ADD_ADDR:
 		/* Can be used with a restricted number of other options */
-		if ((mp_opt->suboptions & ~(OPTIONS_MPTCP_DSS |
+		if ((mp_opt->suboptions & ~(OPTION_MPTCP_DSS |
 					    OPTION_MPTCP_RM_ADDR |
 					    OPTION_MPTCP_PRIO)) != 0)
 			break;
@@ -341,7 +340,7 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 		/* Can be used with a restricted number of other options */
 		if ((mp_opt->suboptions & ~(OPTION_MPTCP_MPC_ACK |
 					    OPTIONS_MPTCP_MPJ |
-					    OPTIONS_MPTCP_DSS |
+					    OPTION_MPTCP_DSS |
 					    OPTION_MPTCP_ADD_ADDR |
 					    OPTION_MPTCP_PRIO)) != 0)
 			break;
@@ -362,7 +361,7 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 	case MPTCPOPT_MP_PRIO:
 		/* Can be used with a restricted number of other options */
 		if ((mp_opt->suboptions & ~(OPTIONS_MPTCP_MPJ |
-					    OPTIONS_MPTCP_DSS |
+					    OPTION_MPTCP_DSS |
 					    OPTION_MPTCP_ADD_ADDR |
 					    OPTION_MPTCP_RM_ADDR)) != 0)
 			break;
@@ -377,7 +376,7 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 
 	case MPTCPOPT_MP_FASTCLOSE:
 		/* Can be used with a restricted number of other options */
-		if ((mp_opt->suboptions & ~(OPTIONS_MPTCP_DSS |
+		if ((mp_opt->suboptions & ~(OPTION_MPTCP_DSS |
 					    OPTION_MPTCP_RST)) != 0)
 			break;
 
@@ -413,7 +412,7 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 
 	case MPTCPOPT_MP_FAIL:
 		/* Can be used with a restricted number of other options */
-		if ((mp_opt->suboptions & ~(OPTIONS_MPTCP_DSS |
+		if ((mp_opt->suboptions & ~(OPTION_MPTCP_DSS |
 					    OPTION_MPTCP_RST)) != 0)
 			break;
 
@@ -1407,7 +1406,7 @@ bool mptcp_incoming_options(struct sock *sk, struct sk_buff *skb)
 		}
 		mpext->data_len = mp_opt.data_len;
 		mpext->use_map = 1;
-		mpext->csum_reqd = !!(mp_opt.suboptions & OPTION_MPTCP_CSUMREQD);
+		mpext->csum_reqd = mp_opt.csum_reqd;
 
 		if (mpext->csum_reqd)
 			mpext->csum = mp_opt.csum;
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 14fca55d4619..b14ca47cc66f 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4043,7 +4043,7 @@ struct sock *mptcp_sk_clone_init(const struct sock *sk,
 	msk->in_accept_queue = 1;
 	msk->fastopening = 0;
 	WRITE_ONCE(msk->fully_established, false);
-	if (mp_opt->suboptions & OPTION_MPTCP_CSUMREQD)
+	if (mp_opt->csum_reqd)
 		WRITE_ONCE(msk->csum_enabled, true);
 
 	WRITE_ONCE(msk->write_seq, subflow_req->idsn + 1);
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 7cdd0a7e8296..708588092f4b 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -31,13 +31,10 @@
 #define OPTION_MPTCP_DSS	BIT(11)
 #define OPTION_MPTCP_FAIL	BIT(12)
 
-#define OPTION_MPTCP_CSUMREQD	BIT(13)
-
 #define OPTIONS_MPTCP_MPC	(OPTION_MPTCP_MPC_SYN | OPTION_MPTCP_MPC_SYNACK | \
 				 OPTION_MPTCP_MPC_ACK)
 #define OPTIONS_MPTCP_MPJ	(OPTION_MPTCP_MPJ_SYN | OPTION_MPTCP_MPJ_SYNACK | \
 				 OPTION_MPTCP_MPJ_ACK)
-#define OPTIONS_MPTCP_DSS	(OPTION_MPTCP_DSS | OPTION_MPTCP_CSUMREQD)
 
 /* MPTCP option subtypes */
 #define MPTCPOPT_MP_CAPABLE	0
@@ -167,7 +164,8 @@ struct mptcp_options_received {
 		    echo:1,
 		    backup:1,
 		    deny_join_id0:1,
-		    __unused:2;
+		    csum_reqd:1,
+		    __unused:1;
 	);
 	struct mptcp_rm_list rm_list;
 	/* Options below are mutually exclusive, see mptcp_parse_option() */
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 85695fe00cc3..affe78649598 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -607,7 +607,7 @@ static void subflow_finish_connect(struct sock *sk, const struct sk_buff *skb)
 			goto fallback;
 		}
 
-		if (mp_opt.suboptions & OPTION_MPTCP_CSUMREQD)
+		if (mp_opt.csum_reqd)
 			WRITE_ONCE(msk->csum_enabled, true);
 		if (mp_opt.deny_join_id0)
 			WRITE_ONCE(msk->pm.remote_deny_join_id0, true);

-- 
2.55.0

