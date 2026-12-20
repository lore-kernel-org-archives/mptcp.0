Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764011;
	b=K3+YhqQmpwW7l0JvYPnpi4PMm9eoGjKtxlUBlUr92u9rwTXsGlW860ho5imD6l6nHtft
	 Ze9RkY1oBLnSUFjqj6nUrM/hfJkPzZeI3j48cDGzElj6lSBMp8rfQKfBR0mIn3FGTcBbl
	 0BEju/xbcVxtBkqleHQEL2nAEFFS5YHAL1OhKe9ZIpdndUYytpNaFvm/y+SMzvgAQ4xTm
	 fJjAd4st0coVaNyoAknL7Mdu4WoetqHRW7FXyvipncsf1n3qgNPEHQznGDzC/8Xn+KFQi
	 /zqu529JIcnOWNeOCWo1z3wSkrf+VrLhDVYWLnbru0A2EuhzbvrgbSD5X3JFpGFu74A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764011;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SsCT8jmA0LlLtjiPkSuRcdGfXvnlk1g4C9kiIRy9kYI=;
	b=yqXQfbGvBvNXyCJGhXLc8rF3/05pAL4rBLLfZEQBu8l8dvGKXG1/f3i4SOYEnbpMgpFp
	 Gvjr7sF9XgbAv8D/n1e5RAWkrCE/h4S9T09lgZ770qWOsyVk7Hvg8Jb9OXr1HBBZrqETd
	 F+Q3t46UmX34TW8HxWTUB7OxgXqi+MYFUsxEgUNXMoH302RcP3g3RIBkGalFwSoUf6Ewi
	 ddJwR5C+muUFFYScGMX0duBN3Gl7eD31ZmNGwLXL7BFK61TSkcOobx7S8X0UzKCt2UypF
	 2QC2JkzPrnaxSYU3f7wy98wlUgNTXYjy1CRSMbBjo7v6UcCOPXaWnKYJxPRbkZfVCnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NrurxEja;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A41C606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 10:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NrurxEja
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61C271F000DA;
	Sun, 20 Dec 2026 10:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764011;
	bh=SsCT8jmA0LlLtjiPkSuRcdGfXvnlk1g4C9kiIRy9kYI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NrurxEjaRA2WVJWLTD3tG6qKnjS3awvsnh6OYWStr7lzp6PpnLVgRfUMmWtAaVh+R
	 c5JzpTfeL0yH94zbeSUQOnqzXyeqX1tHBC6l0mxEb+I57HI2jt+LZXsIv/QlC9A+9n
	 TWKIvosagQs/byGxHf9Wa3eMIWkq+fjR/KBPFwpDh8mmQg2GsJFFEwFQQMgZF0/O+Q
	 zsaxekeZuCBesFzv+lj5yS45oBQc5GpduW6l//1EUlwrlGFYD2ZsPN3k3xoDo4Wt5k
	 AuCX/oqjhIlMshRytgwSDyqhhNhcqw22QNB7QXFkysltXwyt7QC/rGbV0DUq7u+wW6
	 cHnF52VjlZhAg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Sun, 20 Dec 2026 11:53:21 +0100
Subject: [PATCH mptcp-next v6 1/3] mptcp: options: use a dedicated bit for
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
Message-Id: <20261220-mptcp-mib-inval-opt-v6-1-3237397e8bf6@kernel.org>
References: <20261220-mptcp-mib-inval-opt-v6-0-3237397e8bf6@kernel.org>
In-Reply-To: <20261220-mptcp-mib-inval-opt-v6-0-3237397e8bf6@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6377; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=zLwHcam1ucy5A2wvLKOhIUaS74Cl65ue2gmurcDuIrc=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLLVNy+7dIuDTW2xbPiE6QfWKxoLi5z9YCWw+7BOO0f1L
 RbG+NoLHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABNZdYKRYe7vLx+NbzRfnLDC
 kmfCdMb3AhF79vw8a+XKtdandudB/aWMDMfuPZ/WWqazMNRKaem/u1Kmt1ec+ygSIz+vV1Wv8Kq
 VNRcA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Instead of mixing that with suboptions: that's the only non-suboptions
that is present in the 'suboptions' field.

This even cause a workaround with OPTIONS_MPTCP_DSS to exclude this
non-suboptions when checking which other ones are set.

Move it to a dedicated free bit, and adapt the corresponding code.

This is clearer like that.

Reviewed-by: Geliang Tang <geliang@kernel.org>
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

