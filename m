Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044499;
	b=OIL1Yn3R6LmzNlXkUAJYF55WkrT3ZDoW8lEmQpWKd2rLFmMkb0D87oTlopzgy7ajRUAo
	 JJCC0tZNJxo3FUioEKjkC8kozxjYsM5c/6YTFiO9T3c7SMrOeBj4A8eZlrkNdNHaOy71z
	 RGXo2ExAwyMjvNrwl3N8hoHcbiP+epgx/Hd3rMgYwm4HHnqIG7cN0Gcy5KDf0XWsHEEao
	 lqtqjajVD/Ayi4AcbLD9smds/TgvteXrK0Tum/eFsnSoEfTbyJqYyZ02CVr7nlDT8ow/w
	 6BL95PKusX2XnYm/XGGmQefmP1u4MAPPAsa1WFZK6Uh2elMWJMjiXh++jYKUMIbJidA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044499;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+S/sIUYxxde4OmXxynBaHvZzAUNDMsxUR/7w5Z0w7gk=;
	b=GyewCWfnxcUKTTgujU48X6ENOHheR0aFb7V6ttSmf9DzAJj5qBnDl7KncSBbypL8OXOz
	 8vSLGegxblYkWK1dRmpY7GBH3dhXRqkaT5YVFqM4fDu8wVqHWtRQ8g75TKqArMLzQCqeq
	 pm/ql0punaPmfvE04MuPQpuh8J+lS/mB3r7+8zhEdUXAhWbZT/hZ2/EazmS7yPXPAg2Y3
	 0/jk2lszALFYlmHtYXDyfATQmC6E02QG8EAN03/HTlrgw9j/tHsn3JDEJckAXK99b+ARz
	 TYaIFyq8DlUwdCutOIGwMzatTjxu/mp4FjHLew56HFdginS55iSZ4mH7qJf71u8TJ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=v9BuLgsT;
	arc=none smtp.remote-ip=203.205.221.231
Received: from out203-205-221-231.mail.qq.com (out203-205-221-231.mail.qq.com [203.205.221.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D750606A334
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 16:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D750606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=v9BuLgsT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798044495; bh=+S/sIUYxxde4OmXxynBaHvZzAUNDMsxUR/7w5Z0w7gk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v9BuLgsTxWpXOFK03uT25joMOXtaio7kMeh7XKSOIwbkqMueDsx2p5FOdt8rojwa3
	 aHuKjfTq2gjXmPLSgxygoQgv/EtFiWUW1MDzrJTf7da47hhd3QHrFGA1FT8M409XjA
	 CyucRUvZfVnUk7XnizJVOdRIND5DWhtVcI2aXTzk=
Received: from localhost.localdomain ([111.55.9.132])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id C0B8F824; Thu, 24 Dec 2026 00:48:11 +0800
X-QQ-mid: xmsmtpt1798044493trppkkmcz
Message-ID: <tencent_B18CF480B2D00B79FB536280A75524DB2F07@qq.com>
X-QQ-XMAILINFO: MuagZN7e4fMyJzfvzMO/QinpBfYIYPvuR1a6Y+dmu5a3ifkJd00PvPYNTFvFZu
	 BHUhXG9St48aQOSisLGTQj0i2yFOJwWOYaoBwS07wGdRaQ7tjBw18PD60VpeKEtp7CEOGnwPlqT3
	 54w2iCqqhl6pKk1bEw7F9NAUiCBT8soynvVQVD/3D8Q3NNTesbklpo5dEv5kEekKZkTuCFDA+xbY
	 sdZBeU6NDV1SH+ljFq4Q+XXbAM82C9W/vPXFUT0w9TDknPq8hWPdqDySMta2RtOxfOQZbzaLKPjn
	 qV1CmiQO80e9/bHS/AroO7LR1x2PNN6Ej0mh9jOFXStZiR6hxx742MHIm6OSL683gFaGdiwf7iEC
	 HmFhGPn5OSGfUa5ewRftH98qMOnz5isA4NjN3MbOpz82zBYPlBKqB0fdnB+kkPSem5/r9ddq8bI2
	 6HON3URPTfU4y/uoN0/WRZ1T4ck71K+Z1TJPpiG5b4jzVguO5urHSNBTarwbIzPl9axodc6gHh3N
	 Sr0GTML9iwpzQjArqPqD75FsWJ5T2PRWQjxEjMD58JVhjkCbqsLXk/giB2yevrGbxb3Hhb/Aahxg
	 j0WXhW8nKc3mmZsmG1M2yDNRHbvTrbRuK6/egpWDyXwsLOqOiKhUNsbfYKsUmfJqzWo9ElYsWPBH
	 k4wFjfvUl8vCSdlX/qn9HKZJ8q7I/eEZIVSnEnlzV0oHWRh4QYLp32VRWLippP8UbflV/Qzwx3Fh
	 H1aja46zlVKIiioebZKT5tR68jpWyCEPhcls9Y692R2CWxUdXanhTDX14L9W2Id4CD+nFMLrKmo/
	 WV1HYjNcu/AY8rq5jKcDERdBwi8Gq/hMeTQMijKv048CO1NVh1AVwIB2GTiEKf35WNAjPJ2mWYr8
	 GaiwSzWPANx+BUzDYL8ZmDkp+IAfSPrAthImc7zM1QI6e5bUad4X7USuiOJFFRvJoas6RFBHIRRX
	 6Ik7i5crGi+0L4r8GCmsoBNKzNNAa+esUrRRTLnUR2R2ARf5Qos2Aa/BQc2NsU9H8kC84bUYR9dO
	 1J/W9KxGrCgiSOVZq+do6gdr1uZKsYMHfN16SJYcpp0VzFMJFLVpgXkI42PGLAaJmv9OS5lw==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Hang Nan <2122295973@qq.com>
To: Matthieu Baerts <matttbe@kernel.org>,
	mptcp@lists.linux.dev
Cc: netdev@vger.kernel.org,
	Mat Martineau <martineau@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH net v6 1/4] mptcp: take token lookup references with acquire ordering
Date: Thu, 24 Dec 2026 00:48:08 +0800
X-OQ-MSGID: <20261223164811.81548-2-2122295973@qq.com>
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

mptcp_token_get_sock() and mptcp_token_iter_next() take a reference on a
socket found on an RCU-protected hash chain and then re-read state to
decide whether that socket is the one they were looking for.  The
re-validation is only meaningful if it is ordered after the reference
acquisition.

The sockets come from mptcp_prot.slab, which is SLAB_TYPESAFE_BY_RCU, so
the memory a reader still points at can be freed and reallocated as a new
mptcp socket while the reader is between the chain walk and the
increment.  The new owner publishes itself in sk_clone() and
sock_init_data_uid() with

	smp_wmb();
	refcount_set(&sk->sk_refcnt, ...);

and sets the rest of the socket up only afterwards.  A reader whose
increment does not carry acquire ordering can have the re-read of
msk->token and sock_net(sk) satisfied before the increment, that is
against the old object's contents, while the increment itself succeeds on
the new one.

refcount_inc_not_zero() has not provided that ordering since
commit fb041bb7c0a9 ("locking/refcount: Consolidate implementations of
refcount_t"), which removed the ordering the previous atomic_add_unless()
based implementation gave; refcount.h names this exact case as the reason
the acquire variants exist.

commit 5b5d8f351dd9 ("net: restore refcount ordering for lockless socket
access") restored the ordering for the IPv4/IPv6 established lookups,
inet_twsk_purge() and bpf_sk_assign().  These two mptcp sites have the
same shape and are converted as well.  There is no behaviour change on
strongly ordered CPUs.

Fixes: 2c5ebd001d4f ("mptcp: refactor token container")
Fixes: 96d890daad05 ("mptcp: add msk interations helper")
refcount_inc_not_zero_acquire() was added by commit 7f8ceea0c580
("refcount: provide ops for cases when object's memory can be reused"),
so stable branches that do not have it cannot take this change.

Cc: stable@vger.kernel.org
Signed-off-by: Hang Nan <2122295973@qq.com>
---
 net/mptcp/token.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/token.c b/net/mptcp/token.c
index e0f2823f92ef..3429b43a9f7c 100644
--- a/net/mptcp/token.c
+++ b/net/mptcp/token.c
@@ -309,7 +309,7 @@ struct mptcp_sock *mptcp_token_get_sock(struct net *net, u32 token)
 		    !net_eq(sock_net(sk), net))
 			continue;
 
-		if (!refcount_inc_not_zero(&sk->sk_refcnt))
+		if (!refcount_inc_not_zero_acquire(&sk->sk_refcnt))
 			goto not_found;
 
 		if (READ_ONCE(msk->token) != token ||
@@ -370,7 +370,7 @@ struct mptcp_sock *mptcp_token_iter_next(const struct net *net, long *s_slot,
 			if (num <= *s_num)
 				continue;
 
-			if (!refcount_inc_not_zero(&sk->sk_refcnt))
+			if (!refcount_inc_not_zero_acquire(&sk->sk_refcnt))
 				continue;
 
 			if (!net_eq(sock_net(sk), net)) {
-- 
2.47.3

