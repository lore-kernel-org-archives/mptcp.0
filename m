Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044500;
	b=DSkwqU9yTOD9jVrFrZto3IAYJ7szcJggtPkd/GVwij8palXLgp/fZOY3WfVZ7/IoiHz8
	 pd6qE4moPYiVGZD/N13P2/8v05Z4oerAnop5hqz/Ospz0UElFVhvIi3UM5ApoOJ7OgjBE
	 VybqM8xgaIG0wL+zZY3ZWvvYkf+A1nZ2snF6pfPjBYqUIuqBSDMQeBiXSi2K+n6KVOrFD
	 tuFZBB51ahYNSQM8fyvqC7rO6KRDCNLlTmr7oFtGuLZO6N+yA40hqWp16Q9GmV4vZj4Qp
	 Ti6TOasqamG5IE4GZ1VtqGsKiHZsoTSEzoRlWuuTr7OrdSDOGUMjuLFVhU+27mSHwAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044500;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pl/FoGlGAjTIzP7Pmqna6Aa+C2777KBvDt68coYzphw=;
	b=Y7ry3lt2XGYiaKuRvfu7not4315NKonjkKLoG2ZWhz5KM5EzMhxXrP3EUu+KPnAg4/A/
	 8EgTBMhJWHc1w5+BXlAApJjKrdZbSpgJDWPoG8VWVYIlSA6dW3tjKEt3Q2uMRp8brJR7G
	 LHmvH+66axgN3MDyi4c7VB+i7MmM/rV6I6ezvcF3tKdBpo7tvE6lBr7RDdYetguFE+OIH
	 JM9Wa0tgpXanb4DLtZKP/YKc+WaykzRbsRkMBYkXMxTa1J2qQJ0OsVtR665ktcHCf9oWY
	 jQ6VpUl1/6DtA13ha0bSb4JxyR8DDuIwdeW5w2+Ye8Bl6roAKJN/bLn3L4da3e1FFdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=PREc3NUs;
	arc=none smtp.remote-ip=203.205.221.239
Received: from out203-205-221-239.mail.qq.com (out203-205-221-239.mail.qq.com [203.205.221.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F78606A33E
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 16:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F78606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=PREc3NUs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798044497; bh=pl/FoGlGAjTIzP7Pmqna6Aa+C2777KBvDt68coYzphw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PREc3NUs6fdr7WhJZRJZ98CcG93TEtE/OCSpNQHoaY91yDEbdvl7oB2BnvxV7KG4Z
	 ykXR4kmgPWZT0JpeTzbMW8zrcEITH5m7LgSm3CXV2vPn+gIjHnA8uAIOKwm6HYZzMT
	 I5af53RNeMjv3uA/Hd7wjgkkAvhyYw0rUpjZ9TSY=
Received: from localhost.localdomain ([111.55.9.132])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id C0B8F824; Thu, 24 Dec 2026 00:48:11 +0800
X-QQ-mid: xmsmtpt1798044495t6ly4ajzb
Message-ID: <tencent_8C614F1B48675FECE94C65D21742F6C8C408@qq.com>
X-QQ-XMAILINFO: NwU6Bou9okj/XGqdY7m93omI3enzEhoohYj7v6DepGEFveQiuEN+6jdfK0fM/o
	 ZgXv9wdEHO6nor6W3t12o8u8+onmu+QSo29CLQFRs3xjgxWKbBP74CTV4eoTE6KW8cp1LgDWafzc
	 oCdvCIJQsrepK+Jg9rZjiXetGIrPU/BJhrFL2VekAWHKkofRDdKnK09XhupQoAHJ4vuDWFLKhnz6
	 AXXVNd/wjOVYaxoqqPp0k8UZAP2e0QYrMOCkRzMsGD3xHQCwBP7oS0ZtXyyKcf4KeVNwoRLpHc/2
	 kiePdtqv9i0knJvc7qwDWuQDNeNQ16h67hsfTHmuHgwn4AzT9h6OY465xAu2Zsd7PRj9KrXd3erf
	 k7+tlWfwqEWHCFpts2lQouLgwoc05gg8w+u3FGKuN851A59uOwNCr2SItcC0S7ojz8IghD4cuPtC
	 lN8uQo7yWegZ14SRapfBFUp7AHkn+iiQV38Ql7bddGLZiLO1jw1dUQk4S/CqxbggAQzfzRSOqFKW
	 LoPMppwVrPeWS/2uNEgIWGFarwoW13Ub8zZxnQi/8PvqK4WhahfGEJE0TXgDnwTguSoXrbPmlahU
	 jjrLg0ybRu9EhJcnnMBk0iYPmfXg7+E2CbcaJ+4Zpsj5ge+qe0GbbJ2PjvcuuTxGZPlGZy+UxPZU
	 Wm9S+urbT8UiWVXCZfdx1TswdSk1ixIvh9vtFSCX76XuP3AdMR95V5MQu9GtUDcTdy3O+O7BGkc4
	 S1XAo2jLvpL1ydMB0HhUXwdSURXEUKitObUryf8NUT1/ujsK0u8pKwUlToAWOSEQ/0SuChR6gFBo
	 REONXJwbPohq3fkiT8lQueTSF+4J7VswYPNBH0J/hOI+6zUicAscWFvMp8GEaZ7MugpDTvOTxMv7
	 b3Zz6j1CIZ2vCLEz3rLHpj0BB6Koq4qlu24QNTO1u8sJiibMB9MQKMYLbVfOYS3u2/Up4jtKKZdr
	 8+BPKZ+py9j3bkob//C7IOC4o6/EtHZkS6ZMxi5sNlS1FzUMfoC4MP/3b1WvXK5gDaAH1VC1tTDR
	 96c8aLWPUL/RO6if6Z+F//+76pOC9jJ5VE86wQZQ==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Hang Nan <2122295973@qq.com>
To: Matthieu Baerts <matttbe@kernel.org>,
	mptcp@lists.linux.dev
Cc: netdev@vger.kernel.org,
	Mat Martineau <martineau@kernel.org>
Subject: [PATCH net v6 3/4] mptcp: verify the token slot in mptcp_token_iter_next()
Date: Thu, 24 Dec 2026 00:48:10 +0800
X-OQ-MSGID: <20261223164811.81548-4-2122295973@qq.com>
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

The iterator takes a reference on a socket found on the chain of the slot
it is walking and then only re-checks net_eq().  A socket that was freed
and whose memory has been reused by a new msk in the same network
namespace can pass that check, and the callers in pm_kernel.c and
mptcp_diag then use mptcp_pm state that has not been initialised yet.

The token of a socket on a chain always hashes to the slot being walked,
and token 0 is never assigned, so re-read the token after the acquisition
and drop the socket unless it is non-zero and still maps to this slot.

Fixes: 96d890daad05 ("mptcp: add msk interations helper")
Signed-off-by: Hang Nan <2122295973@qq.com>
---
 net/mptcp/token.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/token.c b/net/mptcp/token.c
index 88f0833e92c0..0c19a9301505 100644
--- a/net/mptcp/token.c
+++ b/net/mptcp/token.c
@@ -352,6 +352,7 @@ struct mptcp_sock *mptcp_token_iter_next(const struct net *net, long *s_slot,
 	struct mptcp_sock *ret = NULL;
 	struct hlist_nulls_node *pos;
 	int slot, num = 0;
+	u32 token;
 
 	for (slot = *s_slot; slot <= token_mask; *s_num = 0, slot++) {
 		struct token_bucket *bucket = &token_hash[slot];
@@ -374,7 +375,9 @@ struct mptcp_sock *mptcp_token_iter_next(const struct net *net, long *s_slot,
 			if (!refcount_inc_not_zero_acquire(&sk->sk_refcnt))
 				continue;
 
-			if (hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
+			token = READ_ONCE(mptcp_sk(sk)->token);
+			if (!token || (token & token_mask) != slot ||
+			    hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
 			    !net_eq(sock_net(sk), net)) {
 				sock_put(sk);
 				continue;
-- 
2.47.3

