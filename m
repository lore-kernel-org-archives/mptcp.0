Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503539;
	b=2ehDvTB1untrM0OqvNVLWp2OMyRMgafuvpks3f2a8M/UC/9Yjon4F7GukV2fUJ0amKB6
	 72XO1YJW2NcohWNgaG/kM3OI9exkgMdMRStdf36tc8m4nqjyWNy54/4VLICvCYjD3H/jV
	 aR1F9qqu0MhYB5sI3xbH7AK/SUjLU64NOedPzecACnj+2PBa34lR3dyd8PF2muNYuMe9X
	 R3Eu9ExFmo1vqosx9Mdkerz485c/IjEX5tYM1p6KpumkzQwgiGOkToEOQe8VJY2f/Kjpm
	 JgdeleBStpY86bS2tBhUmnWYTyzCyJx1cEcYSAt4y+qsDRaKdO5DgY8+1IcyGHYiQQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503539;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Gxgw3i64BeArmT2/CWucvVuglYYfS04/pxwWJ1i5aH4=;
	b=QT/EQ5oevlp4CkeTOkT9ep778OkDisqBKDcig1nR6AhgjIyEVdqC0Js5IUWg1VVZWGqz
	 ll0vXhJEmluo8MVslTl++J4PJY80SJTjV1p0t0BJ5DFqNcZPZRiP6VeTpFFgxZ8veyAnf
	 jjOPhyLC6khzcYl7aA+El1pJb4qHPpSrm2eVlIPdVQpOvxqYwVpfVfXRRA/P5d4JTjLnA
	 /N0KFOB1HPhPf+g6+wmeS0LDmPWsOdZEuaP6F2MmVa+AxsEs+vX//b/nWYV6yyiQlITSj
	 VRpmrU9byjLAJKpLeTbNMohrLkVPHypqzzpxFH7k+DyuwcZlQQfDbqBVDEM/WYZopvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IkEDAu/U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D156606A32E
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 10:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkEDAu/U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94C2E1F00936;
	Thu, 17 Dec 2026 10:32:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797503539;
	bh=Gxgw3i64BeArmT2/CWucvVuglYYfS04/pxwWJ1i5aH4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IkEDAu/UdetYZNXuce3uLBA4ArxesRJxJnteDecGH2bihIFbatxR4VgeYVe8jJCg/
	 1SkD9J1uULqiLA2LhXeghz+AKqAFZBPqmexgL3W29fzeo5VsNoQC5Kkb+88E6id5B+
	 mq/p+KESmTTNiAgeeHedxGpbpuiPzJzjx3tOhfCSKXgBX9CYmrlu9OkIeCFIbGhAZ8
	 gMjtHn/IgqtdePozUDY0E0yemYuwQgHZ6/Vx1kj0+iS4mXptQVXEkaSnQnOCBXnZju
	 wk6MFNOILp7QEXM+ggLlUJ/BcGbeFGAL5nfzwrr0ku+Rd8gyhnhYIOdKUo6tOTZS5e
	 /sBbUJcl5hlpg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 17 Dec 2026 11:32:08 +0100
Subject: [PATCH mptcp-next v5 3/3] mptcp: options: reset parsing in case of
 invalidity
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
Message-Id: <20261217-mptcp-mib-inval-opt-v5-3-5a1cec2f9c9c@kernel.org>
References: <20261217-mptcp-mib-inval-opt-v5-0-5a1cec2f9c9c@kernel.org>
In-Reply-To: <20261217-mptcp-mib-inval-opt-v5-0-5a1cec2f9c9c@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3000; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=d0CfLeueJ6sYGS7CnApL4lAjwhBJjZmGZJL23l6qlFM=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKVd+nf/mum/zKlceNTGZ5pDod0VeTKTpi9tffXFvDqW
 /7l15+OjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgInkP2ZkWDhpxeJ+N36Oy5GR
 XPn8/47Mqgz/6xOhVX7ioX71nlvz1zIyPN6ly3KC/4rd8Z7nk8onHwlWd2urbfJoOS4aL7jeuOw
 TNwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When an invalid option is detected -- any unexpected suboptions
combinations or use of invalid sizes -- the current behaviour is to
ignore the currently parsed option.

Receiving such invalid options is suspicious: either this is coming from
a buggy host, or an attacker. In these cases, it seems safer to drop any
previously parsed MPTCP option from such packets. This will likely lead
to a fallback to TCP or a subflow reject, which seems to be a good
reaction in these situations.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v5:
 - Note (Sashiko): two options of the same type in a packet, e.g. two
   ADD_ADDR, are considered as invalid: the RFC doesn't say how to
   handle them, and Linux never sends that. As with TCP, the options
   parsed before a TCP option with an invalid length are kept.
v2: break the while-loop, not the switch-case.
---
 net/mptcp/options.c | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 530ee6e6e38a..ffe800d50071 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -20,7 +20,7 @@ static bool mptcp_cap_flag_sha256(u8 flags)
 	return (flags & MPTCP_CAP_FLAG_MASK) == MPTCP_CAP_HMAC_SHA256;
 }
 
-static void mptcp_parse_option(const struct sock *sk, const struct sk_buff *skb,
+static bool mptcp_parse_option(const struct sock *sk, const struct sk_buff *skb,
 			       const unsigned char *ptr, int opsize,
 			       struct mptcp_options_received *mp_opt)
 {
@@ -227,14 +227,8 @@ static void mptcp_parse_option(const struct sock *sk, const struct sk_buff *skb,
 		 * RFC 8684 Section 3.3.0 checks later in subflow_data_ready
 		 */
 		if (opsize != expected_opsize &&
-		    opsize != expected_opsize + TCPOLEN_MPTCP_DSS_CHECKSUM) {
-			mp_opt->dsn64 = 0;
-			mp_opt->use_map = 0;
-			mp_opt->ack64 = 0;
-			mp_opt->use_ack = 0;
-			mp_opt->data_fin = 0;
+		    opsize != expected_opsize + TCPOLEN_MPTCP_DSS_CHECKSUM)
 			goto invalid;
-		}
 
 		mp_opt->suboptions |= OPTION_MPTCP_DSS;
 		if (mp_opt->use_ack) {
@@ -441,10 +435,11 @@ static void mptcp_parse_option(const struct sock *sk, const struct sk_buff *skb,
 		break;
 	}
 
-	return;
+	return true;
 
 invalid:
 	MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_OPTINVALID);
+	return false;
 }
 
 void mptcp_get_options(const struct sock *sk, const struct sk_buff *skb,
@@ -481,9 +476,12 @@ void mptcp_get_options(const struct sock *sk, const struct sk_buff *skb,
 				return;
 			if (opsize > length)
 				return;	/* don't parse partial options */
-			if (opcode == TCPOPT_MPTCP)
-				mptcp_parse_option(sk, skb, ptr, opsize,
-						   mp_opt);
+			if (opcode == TCPOPT_MPTCP &&
+			    !mptcp_parse_option(sk, skb, ptr, opsize, mp_opt)) {
+				/* invalid option, drop previously parsed opt */
+				*(u32 *)&mp_opt->status = 0;
+				return;
+			}
 			ptr += opsize - 2;
 			length -= opsize;
 		}

-- 
2.55.0

