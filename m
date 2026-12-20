Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764012;
	b=xrnuKOsNwHfeNKWtKyLJ+GAy/OIAIIpvPrQNi3m8nWKbvSy/+dReCYv5uDib3p2xmAqn
	 vdz55UjfLLcmSze1TajFpb6qB8+th4kL5IuUqknJon2JrnR2QPrHDi1wYD5IwJmzfnD6Y
	 GnKPhiV6mTIci9vAcgxWr6PUotrtDc+FrTw0AIMo3XTHExKc1PYerTeif0cVyCdgNT7TC
	 bnnwQGPppU7FK0f56eIvT4QRO2NjcqgEz/N2S4xopcFJ0UdkwEslqkEbLE9/yF/TIYZIH
	 LgQ0rvtxul4HmM2Eg2LAnHIHFp7f3izltjY4o5nVgdF4+txZ3ygR+RYfZcql3RBTpaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764012;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=c01QcYOwVqtAgBk14jBjw8e3F0jC9GwS25/afbDUl68=;
	b=ETVCr6QekL1W64x9kedXxM48coT5k9lS/OhcIA9CHnFvelvQsuT0kzyS2qQ+6apZdi/C
	 J3+iJyijdsIgqZMKsUNCtGX1GvkoTOCcvf+mnaBEMi70iJiLHKhZAzu0PLV4Bslh/69tS
	 GR0o9uwa0SNAZxcjgvfi2c9UwrgY97Yr9zmrQDIjArmrRe9I/puIzpOztFx9gtlRCzxHC
	 Kr4VMR3cXFZ5I18HhAUfd2EOja3xaBMZNUlC61fdxz4Yca1UYU9wi7FR5qeppDSwsPgIs
	 4VhgOOY/7LV8zVzQCPr3J+Hj3ROtpiSZCqh+9scuQOEiJisz2l+WbQfxnhhI84w7EiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4IKr1Wf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53645606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 10:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4IKr1Wf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B9BB1F000DB;
	Sun, 20 Dec 2026 10:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764011;
	bh=c01QcYOwVqtAgBk14jBjw8e3F0jC9GwS25/afbDUl68=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=K4IKr1WffLXZeKBirdWebtrMTOZG3EyU9Xif5r7ZXqRsXB9WUVazMk3UcBxHloQ2h
	 sjcCd4FIV6aA3kmvJ6Bb5XYsrb37FyWAUqb6luDDXm1aaHM1mUVVjhDvvoHbWHBuf1
	 WHbuw6wTmMV6hTzUaQGbBvuif28wn/QaDY37ee2+aZUMhoPIeY6HIlOFnyyxyNQouF
	 xZWG/7mcEgIUK6MkwLtWWUS7kvZb7QK86/tLry02HkwJXOZSLQJ1D4rkluUIc6SW0H
	 e/TwxfT967j7SXowGIoQ1SYfZwbgfhAXgOhyGFUIwCHyFyeytaYNRJ9h3byyKCVdPA
	 IO5dTTgL//hRA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Sun, 20 Dec 2026 11:53:22 +0100
Subject: [PATCH mptcp-next v6 2/3] mptcp: options: track invalid suboptions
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
Message-Id: <20261220-mptcp-mib-inval-opt-v6-2-3237397e8bf6@kernel.org>
References: <20261220-mptcp-mib-inval-opt-v6-0-3237397e8bf6@kernel.org>
In-Reply-To: <20261220-mptcp-mib-inval-opt-v6-0-3237397e8bf6@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Gang Yan <yangang@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=13109; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=bfeoLBwaJHNjF9Yef7VWn0TN3huVx7wQmc/M+sMqsEc=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLLVNy+vslJx4TS+nRnwvGqnJX/q3mc3VXZ2yxV+35XxK
 tPGpqWpo5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCKTxRj+54j/CLGYceTw3isl
 z9Z+3FUzjXch18GfERJbpIQeJ1/7yMfwP0HpZ+CRM39WKE16WXrh+XrRS/v/+HCLLb18eHP7xol
 N/1gA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Any unexpected suboptions combinations, use of invalid sizes, or
MP_TCPRST outside a TCP RST are suspicious: either it is coming from a
buggy host, or an attacker.

Better to track that with a new MIB counter.

Note that receiving unsupported versions, extensions, IPv6 addresses
when IPv6 is not supported, more IDs in an RM_ADDR than supported, or a
DSS next to the MP_CAPABLE in the 3rd ACK, as sent by the
multipath-tcp.org kernel, can happen, so this part shouldn't be
considered as invalid.

Co-developed-by: Gang Yan <yangang@kylinos.cn>
Signed-off-by: Gang Yan <yangang@kylinos.cn>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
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

