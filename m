Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102459;
	b=AJ5HPGxoobBe5zOzQKb8GkRcSPZ4pQDzgtD586WPm+UZjqF8HSd8EOAZI8QQT6Fv62TP
	 jghxnD4m8VqkOK+DOVFh16hVu+dqldFLyAeD/n7LGBFVhQ2IeFVveWWTi3ZXKe4dj8wr9
	 r/aozfTVlAD9kyeak9KIxsAT631oU9D6eCsHoJUUYahbCs/qD8Nlo3EwQf/59GGyMN/a+
	 lkosHvhLuLiPL8QdXvHEeGFy8I4jky9ihMwZOr8cuf9pVkKcPnAXawvMKf7Nh5tDbCm8a
	 J4d+D2RbX0GzmI/tQi3qEFIF32KdyON8rKhcNS2wjnKxUUiGK8HcIeQ94jgEXV6P3lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102459;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/msmfe3hzgSeKBsmWdxyUsS/4jg9aYOI/oJ/FN8EWNs=;
	b=g9RwzOEM4QTot1FJ7FOzt5tnQeW/7mZvnuAiKHF5KoLYUMmZAQzGwhfkuBI7Alm5nwT9
	 RF/hoBHXtUCUciz2YlAdusQzjIt73q8qtgEvirI0pqx5VDqpZALmtBixEfPFaUlRxRLaG
	 ZV2QVJWrjMHhcOL2fjdbza5+Lv6zUCWnppzcYNNUdF9nFsK7+F9YbNCCTkhmBH1TcgnC4
	 MvxLg64qOb0O3M+sU/1pTJud23Vudi+08E3b5VM0pHsB2cFjHUz030E2OQvjKwdW5grLk
	 8ODpggc83BgWgpaWAP6IOxuLvb3VbFbVHaAaMzZF/JYA/sz4x/FHIlK67kogewcMeTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVKGBMkZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9774606A31A
	for <mptcp@lists.linux.dev>; Tue,  1 Dec 2026 05:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVKGBMkZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27F4A1F00919
	for <mptcp@lists.linux.dev>; Tue,  1 Dec 2026 05:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102459;
	bh=/msmfe3hzgSeKBsmWdxyUsS/4jg9aYOI/oJ/FN8EWNs=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=mVKGBMkZGxVEKrG4ACp7K/ythSdWpGF5qBks9tBztWYAihDW3ZszdNw61J7v8xr78
	 iXCiY1sewhTvhl1GSMrurWxX9OBl/tRhVF1WPXJl4y3MtIMyB9u/wqQ7YGSTvM3T6j
	 FAPP6JMmF1nnAUpBAQeS0BOKVoa8upU1mEeVz/QpPPCkjRB1N5+Kk5bdbAK9YIn2XY
	 OKU4l2AWMcf3niukQBA9Z8hnEJ0Y6GXOKrFD3dSXJr5b1q3RvJVQhwK1UfRnl3anxJ
	 IuUPw6p+YXM/3x3qsiNzKXvWI/nRij5jDISxk3e2v3ervN3BkUWK2gPQtPhOWnMxDn
	 flO84eUtEa0qg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-net v6 3/5] mptcp: use SOCK_DONE in mptcp_inq_hint
Date: Tue,  1 Dec 2026 13:20:47 +0800
Message-ID: <0c38f0294d247f77be9c5f51ed99ad04e79fc49f.1796101973.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796101973.git.tanggeliang@kylinos.cn>
References: <cover.1796101973.git.tanggeliang@kylinos.cn>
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

From: Geliang Tang <tanggeliang@kylinos.cn>

mptcp_inq_hint() checks sk_state == TCP_CLOSE and RCV_SHUTDOWN to
decide whether to return a non-zero hint when the receive queue is
empty. Switch to sock_flag(sk, SOCK_DONE) to align with tcp_inq_hint().

SOCK_DONE is set when a peer DATA_FIN or fallback FIN is received, in
mptcp_check_data_fin() and __mptcp_subflow_error_report(). It is not
set by __mptcp_close() or local shutdown(SHUT_RD), so on an empty
receive queue after a local shutdown, on a closed or unconnected socket,
or after an abortive close without a prior DATA_FIN, mptcp_inq_hint()
now returns 0 instead of 1.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index a6780579fda1..c7c65ba86b3f 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2499,7 +2499,7 @@ static unsigned int mptcp_inq_hint(const struct sock *sk)
 		return (unsigned int)hint_val;
 	}
 
-	if (sk->sk_state == TCP_CLOSE || (sk->sk_shutdown & RCV_SHUTDOWN))
+	if (sock_flag(sk, SOCK_DONE))
 		return 1;
 
 	return 0;
-- 
2.55.0

