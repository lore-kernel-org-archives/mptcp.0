Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764013;
	b=yUYFKjod4EAmzvclg7l786xy46bybZJ9zf1pvNPf7bc7jWOV+TK6fXL2ZVZGdBdf1BWO
	 S7SE9hXZSAB/tifsDVr+ZCtf4uu8ZwO2TYpPXDoBS0RRV+Dc4XfxDY30X1/K8rtssot5v
	 vtsUHPl4hCSlLsX0/sh7r0psV8cTiuLkYzq91rga9o6V/h+82Hh8mBaYxqEQ5JuDeZHkX
	 GDifYpWY2AGkvAhlm/BcEF8Ur+OtYoFDgYsweHVhKArMj4EU+9dmaFWUvzSYFUyYWTia1
	 xNRLhk8uW3YDSOI6HWV6LY2nxquHYyqRAVa9R3lpigsFliFl56ecONkImVjUYbUiJMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764013;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xqDKD24HY933/TnOMe75BivthyKpxz+J2YHg2BxBmjI=;
	b=b3Aba5gV8gFEK4AE/M4uWXimbhtVgVOi33MWjtDeT4dCaEOhwzhZZHgXkZcmBQOZoxTQ
	 vi0aXVnKZGF9afS5QvpCNDhI5OLstiyxmonmM1nLE7TLYfvu3KFgE/YzeVpMG3Kfr7EGR
	 VnwvHHfjWqwkgxelzfFN6aBvGvsdBU3ibFYZy3UU4BCIcyTz3Mgr0YRrLhi7zpcqoBTI1
	 b/ACtX4Tgyue/aN78x9hgUcCoftg6aDr+X7MNkammI0MGHVBV/24IVe9/Z3+rrk/NPGaK
	 gv21GZlmB7UT3Kcu7J7DAu5VIHZH66XN4z83OqnUxqIc9nNX6MqD7bNzxvuLFfITmqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdP3X+af;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F40B606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 10:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdP3X+af
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5581C1F000E7;
	Sun, 20 Dec 2026 10:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764012;
	bh=xqDKD24HY933/TnOMe75BivthyKpxz+J2YHg2BxBmjI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MdP3X+afZzeprXmLYTHDucu820nfHkuc09Ph+qbJYElHGKz+CQrG1TN4L+VPz7nYa
	 3vwouOhdAqMqCHXt+xgrT4v6UTSJnvM9BNpxIdcc3ZI2SbmQ2GEe32iWOnq8a3sn5Z
	 cqHeLRbC92xKVU+89cYYnWG+hjztMGKqrXlRMKsgls0ibqKlASIEdgBhNtNeZDvp1h
	 igUkg9zjSRHcq4aYkSuugLN6B66NX8zxudCIzOXHkFJLiCUp4FJ+fNA9CG5X258gyT
	 esrC80R6qpteaEfn6r9bcbUVG+Lm8A6Stie8Gs3sYARlzCuYnZAvG7FC+swwt0/3ad
	 8F3wPWww7ZMmQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Sun, 20 Dec 2026 11:53:23 +0100
Subject: [PATCH mptcp-next v6 3/3] mptcp: options: reset parsing in case of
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
Message-Id: <20261220-mptcp-mib-inval-opt-v6-3-3237397e8bf6@kernel.org>
References: <20261220-mptcp-mib-inval-opt-v6-0-3237397e8bf6@kernel.org>
In-Reply-To: <20261220-mptcp-mib-inval-opt-v6-0-3237397e8bf6@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3639; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=Fa1v54BZLamXp2tXmJKzatF7L49trnKsPYqsjfo+C+s=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLLVN6/QeTVTSdRTftvOxX2PFlicXyFd5bLsst2fzk9M6
 up2We++dpSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEzE6ArD/9AGpYMfFq4xjQya
 fYyzKOzro4++jXvqzSMfsbT8vrhoxz9GhhOz5zYsrf94Y8sPXTbVw/dMtq5X4pbT+vpYXT/mRri
 +MDcA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When an invalid MPTCP option is detected -- any unexpected suboptions
combinations or use of invalid sizes -- the current behaviour is to
ignore the currently parsed option, but not the previous ones from the
same packet.

Receiving such invalid options is suspicious: either this is coming from
a buggy host, or an attacker. In these cases, it seems safer to drop any
previously parsed MPTCP option from such packets. This will likely lead
to a fallback to TCP or a subflow reject, which seems to be a good
reaction in these situations.

Such options are not sent by Linux, and only in rare cases by the
multipath-tcp.org kernel, e.g. an MP_FAIL next to another signal, after
a checksum failure.

Note that, as with TCP, the options parsed before a TCP option with an
invalid length are still kept.

Reviewed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v6:
 - Commit message: clarify which options are dropped, which ones are
   still kept, as with TCP, and who can send such invalid options.
   (Clashiko)
 - Note (Clashiko): the rejection of the other combinations doesn't
   depend on the order of the options.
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
index 0243586c541f..2d7fb820938f 100644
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
@@ -231,14 +231,8 @@ static void mptcp_parse_option(const struct sock *sk, const struct sk_buff *skb,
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
@@ -445,10 +439,11 @@ static void mptcp_parse_option(const struct sock *sk, const struct sk_buff *skb,
 		break;
 	}
 
-	return;
+	return true;
 
 invalid:
 	MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_OPTINVALID);
+	return false;
 }
 
 void mptcp_get_options(const struct sock *sk, const struct sk_buff *skb,
@@ -485,9 +480,12 @@ void mptcp_get_options(const struct sock *sk, const struct sk_buff *skb,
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

