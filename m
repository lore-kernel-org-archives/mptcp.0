Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873229;
	b=nvIXoLnFHGXiA70Bn2ZwPsOIX4g1MTnKZxrZdpmyMz56Y85OwfU2D5P2yciKhOidiauY
	 UwnE9TJ3k3Nx75YajMHcVgge5+d4XEY6yUK8+xIxtd81x2kG/X7vv6YsBrMrmL5LY0wp4
	 rxjWrpdPxc7XPpfCjHtKC7+MapHGZQXBiwIewuGe2mg1+5kaTv3+RoVBCCReAYaYkQP3k
	 ghzSeRgcNnskS9d31g4JnEdw58JpGdvM8u2JzaTcEz5PJ03K9xCbFAo1KYcdNUNdIfjIb
	 czMw4+IMd4MBNGbhKq1tOWTL0wyi3PYIrWUo5k0Wm6GmouHkYjnTWNOPJw4VjDC1EuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873229;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xijW9ByOa+L9D12Yxwozzi4m6yjIJDzF2sUdaqc8mQM=;
	b=mwFxKO5bztKeAXT76gKz7FGS1A6swarxCdKcPeB+PUt665SxMn4B+4aCjsOAd4vRaUQp
	 UJWX6/RLu0Hjn8fnXEOpV9ChlciUNdLzk8bSoJdbSj6UwY24kdZHPaXwXBOAHwEXYjTQe
	 s4PSi9UzpCcbkxQN7mebKVHW2VeiV3NMouh+VcUwAUS89OiZ1jRwTZ32DJ8Gk8hD/75l3
	 T7RzBKP3vwaVMOL5AWzdHTYczXATQlRHrYEyV4cMnZjqpEoLAzApA9nvI/eUclP5dyKuf
	 MRFJxgHtLYvwbsvll2CiCyKqjGDohSW0695TRnKcodh2qLNOZQdPar4OLngwNpSvURA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlHRpzDr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 470D9606A6BA
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 17:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlHRpzDr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67E541F00AC4;
	Mon, 21 Dec 2026 17:13:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873229;
	bh=xijW9ByOa+L9D12Yxwozzi4m6yjIJDzF2sUdaqc8mQM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TlHRpzDrPbfk3P+QFqXlWQnY8lD53OCrJjpzkkcSmlSlWus75QbuuBxyapSNeu2E9
	 lRfw1aPKPV7Y+TKf2zJnoXRc0mJ7eSDORz+DrZJBlIdAI+EprGpuC4XglvedcTgOH/
	 6/5LXScYtrBq0Oet2kNIbDa4tNgd0GW3iM6GvMA64Ldqir4QhKRpjlzPplm+HCcaa1
	 X6D3Lgxok8kJKxbylxwmUJ+C4yQ6EafXm5Hp2gpou2EONOlS3PLty89XuSKBiutEzG
	 xTboxEgiS+JszFqERjhp2LiFFlGqZ3KK5SixbYYRJOtHqdh9es1EPLK8wYmPUHoBE0
	 pmRgDeqr1moZA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 18:13:35 +0100
Subject: [PATCH mptcp-next v7 2/3] mptcp: options: track invalid suboptions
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
Message-Id: <20261221-mptcp-mib-inval-opt-v7-2-486072fc1958@kernel.org>
References: <20261221-mptcp-mib-inval-opt-v7-0-486072fc1958@kernel.org>
In-Reply-To: <20261221-mptcp-mib-inval-opt-v7-0-486072fc1958@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Gang Yan <yangang@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=13325; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=G3fklhiNxmpIarXCbpPXRIaxPKvptl8uxa178K8eRNU=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI14zzXtV7749ewbCLbQa9pgpOnqHWoH7p35cjV1Qsyf
 KMeqxQ97ChlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZiI3GxGhkt8Sq2FrPo7uUtv
 iv9zn7bpZtnrjEkv9nKc57x891/0HFVGhk2TW9TuB+v0TVmosf7Bs7ePbZ+8mzozarYzi3PSqmP
 fLNgB
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Any unexpected suboptions combinations, use of invalid sizes, or
MP_TCPRST outside a TCP RST are suspicious: either it is coming from a
buggy host, or an attacker.

Better to track that with a new MIB counter.

Note that receiving unsupported versions, extensions, IPv6 addresses
when IPv6 is not supported, more IDs in an RM_ADDR than supported, or a
DSS after the MP_CAPABLE in the 3rd ACK, as sent by the
multipath-tcp.org kernel, can happen, so this part shouldn't be
considered as invalid.

Co-developed-by: Gang Yan <yangang@kylinos.cn>
Signed-off-by: Gang Yan <yangang@kylinos.cn>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v7:
 - Commit message: only a DSS after the MP_CAPABLE is not invalid: the
   multipath-tcp.org kernel doesn't use the other order. (Clashiko)
 - Note (Sashiko): the size of this DSS is not checked: it is ignored.
v6:
 - A DSS next to the MP_CAPABLE in the 3rd ACK is not invalid: sent by
   the multipath-tcp.org kernel with MPTCPv1. (Clashiko)
v5:
 - Don't count RM_ADDR with more than 8 IDs: valid, but not supported.
   (Sashiko, Clashiko)
 - Note (Sashiko): TCP options with an invalid length are not counted:
   handled as TCP does, which stops the parsing there.
 - Note (Sashiko): after the next patch, an invalid option on the 3rd
   ACK is only counted once: the MP_CAPABLE or MP_JOIN option is then
   ignored, causing a fallback or a reset, without parsing this packet
   again.
v4:
 - Count options too short to contain the subtype, and MP_TCPRST outside
   a TCP RST. (Sashiko, Geliang)
 - Don't count other MP_CAPABLE versions, e.g. v0 SYN, nor IPv6 ADD_ADDR
   when IPv6 is not supported. (Clashiko)
 - Note: here, the same invalid option can be counted more than once,
   e.g. on the 3rd ACK, but not after the next patch.
---
 net/mptcp/mib.c      |  1 +
 net/mptcp/mib.h      |  1 +
 net/mptcp/options.c  | 86 +++++++++++++++++++++++++++++++++-------------------
 net/mptcp/protocol.h |  2 +-
 net/mptcp/subflow.c  | 10 +++---
 5 files changed, 62 insertions(+), 38 deletions(-)

diff --git a/net/mptcp/mib.c b/net/mptcp/mib.c
index 608cb568897c..c54a20f19cf9 100644
--- a/net/mptcp/mib.c
+++ b/net/mptcp/mib.c
@@ -95,6 +95,7 @@ static const struct snmp_mib mptcp_snmp_list[] = {
 	SNMP_MIB_ITEM("BacklogDrop", MPTCP_MIB_BACKLOGDROP),
 	SNMP_MIB_ITEM("RcvPruned", MPTCP_MIB_RCVPRUNED),
 	SNMP_MIB_ITEM("OFOPruned", MPTCP_MIB_OFOPRUNED),
+	SNMP_MIB_ITEM("OptInvalid", MPTCP_MIB_OPTINVALID),
 };
 
 /* mptcp_mib_alloc - allocate percpu mib counters
diff --git a/net/mptcp/mib.h b/net/mptcp/mib.h
index 34a065b9e8dd..3df08ce01cd5 100644
--- a/net/mptcp/mib.h
+++ b/net/mptcp/mib.h
@@ -98,6 +98,7 @@ enum linux_mptcp_mib_field {
 	MPTCP_MIB_BACKLOGDROP,		/* Backlog over memory limit */
 	MPTCP_MIB_RCVPRUNED,		/* Dropped due to memory constraints */
 	MPTCP_MIB_OFOPRUNED,		/* MPTCP-level OoO queue pruned */
+	MPTCP_MIB_OPTINVALID,		/* Invalid MPTCP option */
 	__MPTCP_MIB_MAX
 };
 
diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 69b6c421669e..0243586c541f 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -20,7 +20,7 @@ static bool mptcp_cap_flag_sha256(u8 flags)
 	return (flags & MPTCP_CAP_FLAG_MASK) == MPTCP_CAP_HMAC_SHA256;
 }
 
-static void mptcp_parse_option(const struct sk_buff *skb,
+static void mptcp_parse_option(const struct sock *sk, const struct sk_buff *skb,
 			       const unsigned char *ptr, int opsize,
 			       struct mptcp_options_received *mp_opt)
 {
@@ -33,7 +33,7 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 
 	/* too short to contain the subtype */
 	if (opsize < 3)
-		return;
+		goto invalid;
 
 	subtype = *ptr >> 4;
 	switch (subtype) {
@@ -58,9 +58,9 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 		/* Only the MPC + ACK can be used with a RM_ADDR */
 		if (subopt == OPTION_MPTCP_MPC_ACK) {
 			if ((mp_opt->suboptions & ~OPTION_MPTCP_RM_ADDR) != 0)
-				break;
+				goto invalid;
 		} else if (mp_opt->suboptions != 0) {
-			break;
+			goto invalid;
 		}
 
 		/* Cfr RFC 8684 Section 3.3.0:
@@ -75,8 +75,13 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 		 */
 		if (opsize != expected_opsize &&
 		    (expected_opsize != TCPOLEN_MPTCP_MPC_ACK_DATA ||
-		     opsize != TCPOLEN_MPTCP_MPC_ACK_DATA_CSUM))
-			break;
+		     opsize != TCPOLEN_MPTCP_MPC_ACK_DATA_CSUM)) {
+			/* other versions can use other sizes */
+			if ((*ptr & MPTCP_VERSION_MASK) !=
+			    MPTCP_SUPPORTED_VERSION)
+				break;
+			goto invalid;
+		}
 
 		/* try to be gentle vs future versions on the initial syn */
 		version = *ptr++ & MPTCP_VERSION_MASK;
@@ -141,7 +146,7 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 		/* Can be used with a restricted number of other options */
 		if ((mp_opt->suboptions & ~(OPTION_MPTCP_RM_ADDR |
 					    OPTION_MPTCP_PRIO)) != 0)
-			break;
+			goto invalid;
 
 		if (opsize == TCPOLEN_MPTCP_MPJ_SYN) {
 			mp_opt->suboptions |= OPTION_MPTCP_MPJ_SYN;
@@ -170,20 +175,26 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 			ptr += 2;
 			memcpy(mp_opt->hmac, ptr, MPTCPOPT_HMAC_LEN);
 			pr_debug("MP_JOIN hmac\n");
+		} else {
+			goto invalid;
 		}
 		break;
 
 	case MPTCPOPT_DSS:
+		/* valid, but ignored: e.g. 3rd ACK from multipath-tcp.org */
+		if (mp_opt->suboptions & OPTION_MPTCP_MPC_ACK)
+			break;
+
 		/* Can be used with a restricted number of other options */
 		if ((mp_opt->suboptions & ~(OPTION_MPTCP_ADD_ADDR |
 					    OPTION_MPTCP_RM_ADDR |
 					    OPTION_MPTCP_PRIO |
 					    OPTION_MPTCP_FASTCLOSE |
 					    OPTION_MPTCP_FAIL)) != 0)
-			break;
+			goto invalid;
 
 		if (opsize < TCPOLEN_MPTCP_DSS_BASE)
-			break;
+			goto invalid;
 
 		pr_debug("DSS\n");
 		ptr++;
@@ -226,7 +237,7 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 			mp_opt->ack64 = 0;
 			mp_opt->use_ack = 0;
 			mp_opt->data_fin = 0;
-			break;
+			goto invalid;
 		}
 
 		mp_opt->suboptions |= OPTION_MPTCP_DSS;
@@ -276,33 +287,34 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 		if ((mp_opt->suboptions & ~(OPTION_MPTCP_DSS |
 					    OPTION_MPTCP_RM_ADDR |
 					    OPTION_MPTCP_PRIO)) != 0)
-			break;
+			goto invalid;
 
 		mp_opt->echo = (*ptr++) & MPTCP_ADDR_ECHO;
 		if (!mp_opt->echo) {
 			if (opsize == TCPOLEN_MPTCP_ADD_ADDR ||
 			    opsize == TCPOLEN_MPTCP_ADD_ADDR_PORT)
 				mp_opt->addr.family = AF_INET;
-#if IS_ENABLED(CONFIG_MPTCP_IPV6)
 			else if (opsize == TCPOLEN_MPTCP_ADD_ADDR6 ||
 				 opsize == TCPOLEN_MPTCP_ADD_ADDR6_PORT)
 				mp_opt->addr.family = AF_INET6;
-#endif
 			else
-				break;
+				goto invalid;
 		} else {
 			if (opsize == TCPOLEN_MPTCP_ADD_ADDR_BASE ||
 			    opsize == TCPOLEN_MPTCP_ADD_ADDR_BASE_PORT)
 				mp_opt->addr.family = AF_INET;
-#if IS_ENABLED(CONFIG_MPTCP_IPV6)
 			else if (opsize == TCPOLEN_MPTCP_ADD_ADDR6_BASE ||
 				 opsize == TCPOLEN_MPTCP_ADD_ADDR6_BASE_PORT)
 				mp_opt->addr.family = AF_INET6;
-#endif
 			else
-				break;
+				goto invalid;
 		}
 
+		/* valid, but not supported */
+		if (!IS_ENABLED(CONFIG_MPTCP_IPV6) &&
+		    mp_opt->addr.family == AF_INET6)
+			break;
+
 		mp_opt->suboptions |= OPTION_MPTCP_ADD_ADDR;
 		mp_opt->addr.id = *ptr++;
 		mp_opt->addr.port = 0;
@@ -343,10 +355,13 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 					    OPTION_MPTCP_DSS |
 					    OPTION_MPTCP_ADD_ADDR |
 					    OPTION_MPTCP_PRIO)) != 0)
-			break;
+			goto invalid;
 
-		if (opsize < TCPOLEN_MPTCP_RM_ADDR_BASE + 1 ||
-		    opsize > TCPOLEN_MPTCP_RM_ADDR_BASE + MPTCP_RM_IDS_MAX)
+		if (opsize < TCPOLEN_MPTCP_RM_ADDR_BASE + 1)
+			goto invalid;
+
+		/* valid, but not supported */
+		if (opsize > TCPOLEN_MPTCP_RM_ADDR_BASE + MPTCP_RM_IDS_MAX)
 			break;
 
 		ptr++;
@@ -364,10 +379,10 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 					    OPTION_MPTCP_DSS |
 					    OPTION_MPTCP_ADD_ADDR |
 					    OPTION_MPTCP_RM_ADDR)) != 0)
-			break;
+			goto invalid;
 
 		if (opsize != TCPOLEN_MPTCP_PRIO)
-			break;
+			goto invalid;
 
 		mp_opt->suboptions |= OPTION_MPTCP_PRIO;
 		mp_opt->backup = *ptr++ & MPTCP_PRIO_BKUP;
@@ -378,10 +393,10 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 		/* Can be used with a restricted number of other options */
 		if ((mp_opt->suboptions & ~(OPTION_MPTCP_DSS |
 					    OPTION_MPTCP_RST)) != 0)
-			break;
+			goto invalid;
 
 		if (opsize != TCPOLEN_MPTCP_FASTCLOSE)
-			break;
+			goto invalid;
 
 		ptr += 2;
 		mp_opt->fc_recv_key = get_unaligned_be64(ptr);
@@ -394,13 +409,13 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 		/* Can be used with a restricted number of other options */
 		if ((mp_opt->suboptions & ~(OPTION_MPTCP_FAIL |
 					    OPTION_MPTCP_FASTCLOSE)) != 0)
-			break;
+			goto invalid;
 
 		if (opsize != TCPOLEN_MPTCP_RST)
-			break;
+			goto invalid;
 
 		if (!(TCP_SKB_CB(skb)->tcp_flags & TCPHDR_RST))
-			break;
+			goto invalid;
 
 		mp_opt->suboptions |= OPTION_MPTCP_RST;
 		flags = *ptr++;
@@ -414,10 +429,10 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 		/* Can be used with a restricted number of other options */
 		if ((mp_opt->suboptions & ~(OPTION_MPTCP_DSS |
 					    OPTION_MPTCP_RST)) != 0)
-			break;
+			goto invalid;
 
 		if (opsize != TCPOLEN_MPTCP_FAIL)
-			break;
+			goto invalid;
 
 		ptr += 2;
 		mp_opt->suboptions |= OPTION_MPTCP_FAIL;
@@ -426,11 +441,17 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 		break;
 
 	default:
+		/* Not invalid: maybe used for experimentations */
 		break;
 	}
+
+	return;
+
+invalid:
+	MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_OPTINVALID);
 }
 
-void mptcp_get_options(const struct sk_buff *skb,
+void mptcp_get_options(const struct sock *sk, const struct sk_buff *skb,
 		       struct mptcp_options_received *mp_opt)
 {
 	const struct tcphdr *th = tcp_hdr(skb);
@@ -465,7 +486,8 @@ void mptcp_get_options(const struct sk_buff *skb,
 			if (opsize > length)
 				return;	/* don't parse partial options */
 			if (opcode == TCPOPT_MPTCP)
-				mptcp_parse_option(skb, ptr, opsize, mp_opt);
+				mptcp_parse_option(sk, skb, ptr, opsize,
+						   mp_opt);
 			ptr += opsize - 2;
 			length -= opsize;
 		}
@@ -1291,7 +1313,7 @@ bool mptcp_incoming_options(struct sock *sk, struct sk_buff *skb)
 		return !mptcp_over_limit(subflow->conn, sk, skb);
 	}
 
-	mptcp_get_options(skb, &mp_opt);
+	mptcp_get_options(sk, skb, &mp_opt);
 
 	/* The subflow can be in close state only if check_fully_established()
 	 * just sent a reset. If so, tell the caller to ignore the current packet.
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 708588092f4b..000f0b5aaa22 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -965,7 +965,7 @@ struct sock *mptcp_sk_clone_init(const struct sock *sk,
 				 const struct mptcp_options_received *mp_opt,
 				 struct sock *ssk,
 				 struct request_sock *req);
-void mptcp_get_options(const struct sk_buff *skb,
+void mptcp_get_options(const struct sock *sk, const struct sk_buff *skb,
 		       struct mptcp_options_received *mp_opt);
 
 void mptcp_finish_connect(struct sock *sk);
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index affe78649598..c6fdf420aba8 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -205,7 +205,7 @@ static int subflow_check_req(struct request_sock *req,
 	}
 #endif
 
-	mptcp_get_options(skb, &mp_opt);
+	mptcp_get_options(sk_listener, skb, &mp_opt);
 
 	opt_mp_capable = !!(mp_opt.suboptions & OPTION_MPTCP_MPC_SYN);
 	opt_mp_join = !!(mp_opt.suboptions & OPTION_MPTCP_MPJ_SYN);
@@ -311,7 +311,7 @@ int mptcp_subflow_init_cookie_req(struct request_sock *req,
 	int err;
 
 	subflow_init_req(req, sk_listener);
-	mptcp_get_options(skb, &mp_opt);
+	mptcp_get_options(sk_listener, skb, &mp_opt);
 
 	opt_mp_capable = !!(mp_opt.suboptions & OPTION_MPTCP_MPC_ACK);
 	opt_mp_join = !!(mp_opt.suboptions & OPTION_MPTCP_MPJ_ACK);
@@ -594,7 +594,7 @@ static void subflow_finish_connect(struct sock *sk, const struct sk_buff *skb)
 	subflow->ssn_offset = TCP_SKB_CB(skb)->seq;
 	pr_debug("subflow=%p synack seq=%x\n", subflow, subflow->ssn_offset);
 
-	mptcp_get_options(skb, &mp_opt);
+	mptcp_get_options(sk, skb, &mp_opt);
 	if (subflow->request_mptcp) {
 		if (!(mp_opt.suboptions & OPTION_MPTCP_MPC_SYNACK)) {
 			if (!mptcp_try_fallback(sk,
@@ -912,7 +912,7 @@ static struct sock *subflow_syn_recv_sock(const struct sock *sk,
 		 * reordered MPC will cause fallback, but we don't have other
 		 * options.
 		 */
-		mptcp_get_options(skb, &mp_opt);
+		mptcp_get_options(sk, skb, &mp_opt);
 		if (!(mp_opt.suboptions &
 		      (OPTION_MPTCP_MPC_SYN | OPTION_MPTCP_MPC_ACK)))
 			fallback = true;
@@ -925,7 +925,7 @@ static struct sock *subflow_syn_recv_sock(const struct sock *sk,
 		    TCPHDR_SYN)
 			return NULL;
 
-		mptcp_get_options(skb, &mp_opt);
+		mptcp_get_options(sk, skb, &mp_opt);
 		if (!(mp_opt.suboptions & OPTION_MPTCP_MPJ_ACK))
 			fallback = true;
 	}

-- 
2.55.0

