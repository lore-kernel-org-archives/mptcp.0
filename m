Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420726;
	b=GPC6WmR8plJexnXJhCczSQsNpHRYS/uA2oxtudCWn2J61GC7gnTO6hGe1fED87wPZdBr
	 d299htt29sP0DytXdZhPBvyZ5Y2q2/namkYXm1LXKRudnaWotFQAUEgdaQjEqPV0PUdwI
	 lCY+NJ0pydo/+MRJqhx49HDnu1aRkk23lV2aLdvlS9TZE6yF5g2/a4B7o9/A2x/VS0JSu
	 MTmF8pAsQo3ZhHOECQiayN0zlKfoBd2Y9n63BFR0ImZ0qW6xM6oMy+VW4ditWL8CYv9Ar
	 VyFD6c3bGjMeLcPTaGMH1/zoQ8As0TzSj/7IwdLeUu0PZ5VIcBB59sdJskYWbHDMY9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420726;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LohzqWoDVeA2EH7Gx7PuBG1MZatoEo6NUocvGmgY9cA=;
	b=iFbKiTQ3GGsHSlmZ6jpdtTp1xiAJgYI/NbTE6oMI7hLILeUMl5ZemFnyf10amuN7lPfL
	 qjrAuz7vxt+7WR9pBKINki93lVjU3f5ysp9vl0kgZqsiCC1R4586KVhOvUoO3vKTFQ10D
	 h6ovyzzXBbBSS//igUl5OH4gjCd/QkgWMOUTfYDCpCvIX7yUTWq2gXW0SfvDVwHZpBtB9
	 HtzX4tN9l9k9Hw9s5MAaBzzn3f9KDpb6i61YGUwq4Tp2VdUa1Tdq8zYH0MtZ2eoRiH91/
	 3nRPHrKsik3JzbdnLf0Yqz9G+pIuPMi500FGCI6k0ISF/ONgp3rFpsZCcTbKQxQNORw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOYRqUFv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B859606A32C;
	Fri,  4 Dec 2026 21:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOYRqUFv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53FF11F00A06;
	Fri,  4 Dec 2026 21:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420725;
	bh=LohzqWoDVeA2EH7Gx7PuBG1MZatoEo6NUocvGmgY9cA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GOYRqUFvTEnXGRYGKLZm6xSX1FD8c2sHeVCpK41ckf/2WgO3O40zkirJEeqBUeOOi
	 oRgjgB4tsK15/QpB5cR55vhu9CUdeSoeT6GG3SUnn+oj9DjwsMfYzhNQAMoiGXJ7Ep
	 TbNGX9hrroaD6667mh4nWM1B9YBh1A9FkmlSan0d/IyRTTWUX4pS1fkWWGNFfbSBzH
	 Ub7Kbi0q0TM5iyjGKCwDJwEjxxLZMxBeNbIh/kNca75fCv5O5NlPPCN4hm0fmejMoT
	 0a72TONOjAgAdGEHMVuMF/nMGXANRsY7MaAkC0tuUi74KHTUkFCjhSRQfLGci1w2rA
	 v40R+R0yOtXoQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 04 Dec 2026 22:44:41 +0100
Subject: [PATCH net-next 09/10] mptcp: add msk_is_mptcp() helper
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-net-next-mptcp-misc-feat-7-5-v1-9-1449de51adae@kernel.org>
References: <20261204-net-next-mptcp-misc-feat-7-5-v1-0-1449de51adae@kernel.org>
In-Reply-To: <20261204-net-next-mptcp-misc-feat-7-5-v1-0-1449de51adae@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Yonglong Li <liyonglong@chinatelecom.cn>, Shuah Khan <shuah@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1863; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=eNDBQQg23cb1QCvrbG7g6V1qSaWKNJkU3tDD5UiVrJo=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKFTULt+19PDWwXXPWL+eBeT3YWOcfYddvuhXC9bpxy/
 W1i0vSPHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABP50M/wP6F3153nfBn5HnaR
 LZNSrHTZC3odNbdGiTP1CLYo5HibMzJ07IgoXPfsQ90qHichSVuGnOkBRzR9Wuqny744V7YhPoc
 NAA==
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Geliang Tang <tanggeliang@kylinos.cn>

Introduce msk_is_mptcp() to check whether a socket is an MPTCP socket
(IPPROTO_MPTCP on SOCK_STREAM), modeled after sk_is_tcp(). Unlike
sk_is_mptcp() which tests a TCP subflow socket, this helper takes an
MPTCP socket directly.

The naming follows the convention of rsk_is_mptcp() to distinguish it
from sk_is_mptcp(). This helper will be used alongside sk_is_tcp() to
add MPTCP support for BPF sockmap, Landlock and in other places where
MPTCP socket type checking is going to be needed.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Reviewed-by: Günther Noack <gnoack3000@gmail.com>
Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 include/net/mptcp.h | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/include/net/mptcp.h b/include/net/mptcp.h
index ad7005b574bb..53ec88673368 100644
--- a/include/net/mptcp.h
+++ b/include/net/mptcp.h
@@ -144,6 +144,13 @@ static inline bool rsk_drop_req(const struct request_sock *req)
 	return tcp_rsk(req)->is_mptcp && tcp_rsk(req)->drop_req;
 }
 
+static inline bool msk_is_mptcp(const struct sock *sk)
+{
+	return sk_is_inet(sk) &&
+	       sk->sk_type == SOCK_STREAM &&
+	       sk->sk_protocol == IPPROTO_MPTCP;
+}
+
 void mptcp_space(const struct sock *ssk, int *space, int *full_space);
 bool mptcp_syn_options(struct sock *sk, const struct sk_buff *skb,
 		       unsigned int *size, struct mptcp_out_options *opts);
@@ -255,6 +262,11 @@ static inline bool rsk_drop_req(const struct request_sock *req)
 	return false;
 }
 
+static inline bool msk_is_mptcp(const struct sock *sk)
+{
+	return false;
+}
+
 static inline bool mptcp_syn_options(struct sock *sk, const struct sk_buff *skb,
 				     unsigned int *size,
 				     struct mptcp_out_options *opts)

-- 
2.55.0

