Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873230;
	b=TWxGIic7frrr1gPtVdruIG6TrvyFqJUhU5kyUolWWKYFuQp6a6Cfgh8iMO3IB96M7lFh
	 k1PWK9iN4DTPmjmpiEjtc6s/n6tMK7ob6C9oxlUq8lThuQtx24J6Rtuq1kIswosUZ7Z1j
	 pqeudgvwrsf6FXzwBWhQtIg/vU6j+GH9FeaFwI7QZUV/Y97TTY9AKvxrHse7JbYihYjAj
	 AVzjiJT/Af3DAgM92jo1NU07oRG4UxnO7hQxuuUTXLQ/YIDDD/g6+jJqRDoRcqiSGAX+U
	 c9pWf7AZY66v4RVST4aBEKaZWaMkbp2kH6BoTnbrcoeilJLR6J/qbZ77ohv6KmmKBmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873230;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=o+lPzpzGBi3Qtm9t7EwM+6PY7Dkb0JXNpKuGuZrFMjM=;
	b=FQGO5OYa8cXtU476xEBUIESdyMdDGPFTujf2tOz/V9EYOoyXjrye579Hu9mnrU9EEr+K
	 a7lBfgFK78OcZ2sWDmjxClFtYVHLlaoiXiKDeu63mde4JC2umOhZyFrEyALnSVkUx0y4F
	 d7VhXL71YeSH/If+uJchZekVwHPEFEo6sHY3mn5ILPunVVb/LXdf66fr1Uva8AJPOaZXS
	 mjgb/cuYkHUQcw7EUUqQTt8YxkHFnfCxOkl5p21GvZYQSepb02Sf3nRdhbCKbHGqNYniT
	 h0CfsfY5Uqrd4u4qKwGGBvQ2dntyFD6dPk/BhGuByTSiNSqFVjDEQ/U/iRjwSz6DYOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qs3HJP1h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A82606A689
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 17:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qs3HJP1h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62C031F000DA;
	Mon, 21 Dec 2026 17:13:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873230;
	bh=o+lPzpzGBi3Qtm9t7EwM+6PY7Dkb0JXNpKuGuZrFMjM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Qs3HJP1hQQvORHYEjJtIb0wBa8ViSyQSpss6s5tMLw2qi1u7ig31KAfgjgWb911D5
	 B3JG8CA+h/DyPdp3EKer8SRwidyEFORkwb3n3XNrA3OfTmKRFS+MIon3QJ9Sad7EBM
	 bbRF3sUM/OXXOyAYfGUb5sqUQo3i2omLUiNf6dOdd3jygB+TA+8kSlQ2Wl4QFUan4j
	 pwJNd/DTsnrGTp5Mj2w7q9TXQ9gTjJWx0SWF/m46nF1i5kg53h5mqMxKwmB7QSsiwj
	 1gyrYAhZBNwhYjPUTjWhfED5fIIBif/+RnUAhArMR9BmOtlap2q1o15L3dYX9AahLI
	 xxcaH73unqJ4w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 18:13:36 +0100
Subject: [PATCH mptcp-next v7 3/3] mptcp: options: reset parsing in case of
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
Message-Id: <20261221-mptcp-mib-inval-opt-v7-3-486072fc1958@kernel.org>
References: <20261221-mptcp-mib-inval-opt-v7-0-486072fc1958@kernel.org>
In-Reply-To: <20261221-mptcp-mib-inval-opt-v7-0-486072fc1958@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4065; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=SbNXSjQaQK1lzuRjFVa+waN0T0/mK6EC5uICHCFCguI=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI14zxjuEyjCvgKxK/NdOhfs7ffVITXtO6BZeOFt+tmR
 M+OynHrKGVhEONikBVTZJFui8yf+byKt8TLzwJmDisTyBAGLk4BmIjQZYb/+eIHxPV38E3JiOU9
 s/im1+n6aRu2f63eWViRuffZVp2wYkaGfY+SglVXuMade3iHsXB17sXfyZ+PPC8+VrO8uDc0yv8
 uNwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When an invalid MPTCP option is detected -- any unexpected suboptions
combinations or use of invalid sizes -- the current behaviour is to
ignore the currently parsed option, but not the previous ones from the
same packet.

Receiving such invalid options is suspicious: either this is coming from
a buggy host, or an attacker. In these cases, it seems safer to drop all
the MPTCP options from such packets. This will likely lead to a fallback
to TCP or a subflow reject, which seems to be a good reaction in these
situations.

Such combinations are not sent by Linux since v5.15, and only in rare
cases by older versions, e.g. an ADD_ADDR next to the MP_CAPABLE, or by
the multipath-tcp.org kernel, e.g. an MP_FAIL next to another signal,
after a checksum failure. Linux can still send an MP_CAPABLE with an
unexpected size in rare cases, e.g. with TCP Fast Open when the SYN is
lost, but this was already causing a fallback to TCP.

Note that, as with TCP, the options parsed before a TCP option with an
invalid length are still kept.

Reviewed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v7: commit message: Linux versions before v5.15 can also send some of
    these invalid combinations, in rare cases (Clashiko). Also mention
    the unexpected size with TCP Fast Open.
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

