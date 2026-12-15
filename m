Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358394;
	b=tDGbfQ8bwkKWx4iDkZVnG/4PGNHBJBhtf+1K8CJuka3iN3htlSCrmDTP5mmZTxX1Gvj2
	 TiDIii6cHthz4/qYipG7bM45aKNlVfbua8FhtK+57zcz6MQw1734hdDGb3VmCj43NsY2E
	 UDQeEUtasSCofw3fGeFJrEgt5ta29Jgo/wVMr9BiLJ3dnr9UMtp+8Pc+HMayLGBhHOHmA
	 9h4Yi8q2U4QLptFBsWyY4DOz/uV5mtl+0HrZeiObPRFX1EmNVvS0dw27vQ/YVxuRsB3FN
	 FylMTB5PWc7MEhuCHCfqOJcX03i7+xMKMbtuoCVXH+y4qmOYiG80aVlyFnpbxuklUGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358394;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uX+4ODbkXu3Z7HGGduMC9jbgY86QvcTlt/6lZ9OFFBA=;
	b=oVfZs74OVOBukcqOpb+3aSRJV8szU2I7lwLJRKHeOZ42YLolghbxmTm884RY8BUFzuaB
	 nKZOlym5i885RSX2i0EtCisZDLEaEWQ8wNWyJy2cAZAbF7mcMXlBt778ZXUVwPNStpdU/
	 td7x76xpJP6xyZbnVbwMIp/GDsBtU8peDGgxr6D/EuPImTqz2QmdYjdn3CEdD+37HSmQ7
	 kSIYk1Ko6lmFJnV4PeSDqZWj0OQIvzqcpQApHholVbrX0pGY35raVWgxrPX4iCXv0cqH0
	 MaVkCw7apM6r48kQa2AcmSTgluzGekmmFO6WQmjk/QCeH3ENa0WTi3JG+vR/IDJOU3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcvvjBZZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 518EC606A338
	for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 18:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcvvjBZZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B5431F0156A;
	Tue, 15 Dec 2026 18:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358394;
	bh=uX+4ODbkXu3Z7HGGduMC9jbgY86QvcTlt/6lZ9OFFBA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PcvvjBZZMKJFHe/UrzRC+yo7Zx1ThDWBIqPbpB6mgJEI9tpDMTXSPfwZJgHK4h/bf
	 8/keaH76HM2TbHImFwlKAUOH+sUnOOd2IceMLiYKYW8Xv9tKafKjnxtqNVvUu78mPS
	 2mKkPGYKlJbwToIJ3XWRMap8SqO+YTJKQstRdz38rWJsppdvTmyz20gpKE23jXQzMP
	 ze/iNNb64bbSVjdxb6vbrL/WHWg2sQ/hJSi3ivw8BwNU6B95Sy6SWQXU2FBXNdy6CS
	 xKVv8OGaj0H66Z0PrbtzBrlijFSIk2I4p+3fgQye5zrjG+6f1QWQB7UDZcl+A8SsJs
	 JHVaCR75patDw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 15 Dec 2026 19:13:01 +0100
Subject: [PATCH mptcp-next v4 3/3] mptcp: options: reset parsing in case of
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
Message-Id: <20261215-mptcp-mib-inval-opt-v4-3-4ed301edbdd9@kernel.org>
References: <20261215-mptcp-mib-inval-opt-v4-0-4ed301edbdd9@kernel.org>
In-Reply-To: <20261215-mptcp-mib-inval-opt-v4-0-4ed301edbdd9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2722; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=iwPM1qRp/4u4ylMZ0K5tl6dEOGk3QK1Y82TWoIHEW7c=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVm017f9nGXqy/vjV189MVE/6z3n5k825y5bW3th3lE
 7wucohe6ShlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZjIhUyGvyLzcv5+KJcqYiiU
 iohqi76b61EayPlfsfwDn+Z23UKFaEaGN8yRtx323QybGs3v38lWP2nF7PevJF/MWPfYsMdse7k
 JDwA=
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
v2: break the while-loop, not the switch-case.
---
 net/mptcp/options.c | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 18e580993852..83920a75ee90 100644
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
@@ -438,10 +432,11 @@ static void mptcp_parse_option(const struct sock *sk, const struct sk_buff *skb,
 		break;
 	}
 
-	return;
+	return true;
 
 invalid:
 	MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_OPTINVALID);
+	return false;
 }
 
 void mptcp_get_options(const struct sock *sk, const struct sk_buff *skb,
@@ -478,9 +473,12 @@ void mptcp_get_options(const struct sock *sk, const struct sk_buff *skb,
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

