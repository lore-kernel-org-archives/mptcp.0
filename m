Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044501;
	b=Cxvm1mChQE9u8aTEVwIgkFvr1ftuvbG90SPaIgtSHN0wiYAKaFnkHJj7vUTUhMsPjDtL
	 3LyMgfCxYh/V14o0LcAN8Y33eZRpuS2YiD/08oeTmTtGlXr3nORvtca9TDSUVR4WtWEuS
	 zBaOQDfqoAkMkQno7o0OJyrgsUsmfwZDHJAqoOWyAeMs+nf1c03GUyQz4YZAEzPMfG/RB
	 VlO6aJzu8JWn6zFe6D4whXl6t9KpWuQuROpkWiEa8vlWwTD5JWYyzx8UVt+nyDfiurrf5
	 EVmjNgU/fChhpPb1hk87q+bmlTNUu4RLjIAxr0OLYS/DF2/8z8OqeNaTAl/M8oorCGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044501;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dd+cKH/VpslZ3QjOaoxr+2hDEQxbY74us74hjf+dloA=;
	b=iGl87PPs6PrmeEuqitQSbFvoCHGQT3zAmZHPOaKZavlKVTUXuLyQ51T+XJuCzxTWqDhU
	 5TVXl7G3aE/mzdG5falWAZ9d2ekPzsq5IoF4d7c46cIEfTODkisprG+GzSnU98wh/1gBO
	 urefIqJFCVcL795BBe/GszaO1hJWmgO0VRcA+Ha/f8coVhdAqSCMPh12vL0hUqJhJ5F7L
	 26bIe0GQl3sBpT149FZwLm1R1GsxX3JK7N5yv02VePQzSdic2/F+f+X4aINV6BwnK7se2
	 8RJyBYm08yrAgxhU9NDuNMZaRjjYI5KWgFjYR0AkiT5BEU21hv2DwANxYRs0MB/ccPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="a5WcX/DW";
	arc=none smtp.remote-ip=203.205.221.240
Received: from out203-205-221-240.mail.qq.com (out203-205-221-240.mail.qq.com [203.205.221.240])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFA3606A68A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 16:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADFA3606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=a5WcX/DW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798044498; bh=dd+cKH/VpslZ3QjOaoxr+2hDEQxbY74us74hjf+dloA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a5WcX/DWgz6ovX6u2OaREVL/LvscIyR5eyDqnZ+nV/vsw+zXzR+bC3rPaPVw9RNtZ
	 UBTH+ApiMovazCzBecaOoCREAUqLUqYvEvVhx1/H5OZ90CKJq4DzZLaGUq08412cdq
	 ooFzkxon/tN7o2WgXCaOacFK2HMqzJFxTFTZvwHw=
Received: from localhost.localdomain ([111.55.9.132])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id C0B8F824; Thu, 24 Dec 2026 00:48:11 +0800
X-QQ-mid: xmsmtpt1798044496tha4bjf98
Message-ID: <tencent_254CF4A2DBBE8EB8F6490E09FC6B2A5DBA05@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25GIxASvIbX6UW1Kl6yn+y5Vbl+dWfTwR8t6+nUsDKETcJFrn0KNs
	 eXM9+4BkVho8FRyFvTtswzuirfJFNIYqDg+kEKHpAKQ7Lb4k5g/LKN9bK8FoDUW7BtX5q34RQViZ
	 bYpmJqriXeCYpYARZg9uCytw47W/sJb2xCILMsopCvII92+iaEXzal9TzcqvkB0D7xCMh6VgKWH6
	 scSYgekiAW0JOByrNtAXldShsVGuk4ISKoFiYnPyHwpcFl42zy+h1ed1vQ5O9+gOFWH5/6n2yrAA
	 rUEaTSJSV9sSPKEuwLsxLTSDZDeLp2pGcWG+bvRNNMAbfgE3cpP7YSLV/l9frCiS9yuI7QuD1Dd8
	 E6IKU7+YK0W6zTbn2+Ovv3NN7dGZEgLVx5e6PqJ4T61TPhIfTdP48OZOrhOg4Vuzv5SJzRFvJZz6
	 uxgvJCoegGL/ac4VpAbDeZOhcLvCpDYi6vkkJWrRrHFGUYQgZLZAl7f/oHeiDQ6xk1cRhL5sMST8
	 NTlh67FImE9nrhVgNssmqqNGKl2QUBSRdSEzmgeQTjsUhoOY5Abfevs2APAhfXLuNxpoGa1TVZYg
	 D2/jsts4w4VBp07I56a9tp4wwA0BeyP8Kun06HJx1aB1ff5n7ATF/aQ9e02QVi7yTpuIPOcauIPO
	 HWwpyZPzZFyiZEwnbtMTv6Ef/KBgrsxznDTSybgjBr3oTiyAe2XxyJwHWmfp5L1jRs1EHAgHFtTw
	 k8CqUmpHaiIQTmjlUQdU5jldKDvKDuY0DXjVLC4EeYDXs2VPy+06h9DANgDk6fgL//ziYmJoLpqH
	 8JJWgfJqT85E4QcZHTngxuQFdqcDCZt0ZSwscgHAH7FsdU5qiVqDtACJQ3f7gngxjv94MWRKdoHN
	 0sPbKsK26GoUXWNFNwOn8Xk9zblPyym82i3P15oDwxUJNtdsl2Hfyszf8UgR0cjEkT9A/Xxul7Kf
	 ZaYkaldZjCzRf29fgZvz7+r82HRmXSUeBscswOU0IYBlCwwMfz+IVrAvK8dKfDiLmbtxwOxWUqEN
	 r2L0qwh2032XyYbPNu774jBxo8pPRna1mGdv9myqsOyuNXJkN1nB7TAEVZwGty6ukb6LNC2Q==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Hang Nan <2122295973@qq.com>
To: Matthieu Baerts <matttbe@kernel.org>,
	mptcp@lists.linux.dev
Cc: netdev@vger.kernel.org,
	Mat Martineau <martineau@kernel.org>
Subject: [PATCH net v6 4/4] mptcp: reject token 0 in mptcp_token_get_sock()
Date: Thu, 24 Dec 2026 00:48:11 +0800
X-OQ-MSGID: <20261223164811.81548-5-2122295973@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223164811.81548-1-2122295973@qq.com>
References: <20261223164811.81548-1-2122295973@qq.com>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Token 0 is never assigned to a connection: __token_bucket_busy() treats it
as busy, so no lookup can ever succeed against a live socket.  The RFC 8684
token field does allow zero, but this implementation never uses it.

It is, however, the value mptcp_token_destroy() stores into a socket that
is being torn down, and the value a freshly allocated msk holds until it
is hashed.  Both validations in mptcp_token_get_sock() compare the socket's
token with the requested one, so for a request for token 0 they cannot tell
a match apart from a socket whose token has just been cleared.

The token comes from the wire: mptcp_parse_option() copies the MP_JOIN SYN
token without validating it.  A lookup for token 0 can therefore return a
dying or half-initialised msk, which subflow_token_join_request() then
hands to mptcp_pm_get_local_id() and, when the subflow uses a different
source port, to mptcp_pm_announced_has_ssk(), which walks
msk->pm.anno_list.  That list is only initialised later, from
mptcp_pm_data_init().

Reject token 0 before walking the chain.

Fixes: 2c5ebd001d4f ("mptcp: refactor token container")
Signed-off-by: Hang Nan <2122295973@qq.com>
---
 net/mptcp/token.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/mptcp/token.c b/net/mptcp/token.c
index 0c19a9301505..9c81a50a9d61 100644
--- a/net/mptcp/token.c
+++ b/net/mptcp/token.c
@@ -263,6 +263,10 @@ bool mptcp_token_exists(u32 token)
 	struct mptcp_sock *msk;
 	struct sock *sk;
 
+	/* Token 0 is never assigned, but is what a torn down socket holds. */
+	if (!token)
+		return NULL;
+
 	rcu_read_lock();
 	bucket = token_bucket(token);
 
-- 
2.47.3

