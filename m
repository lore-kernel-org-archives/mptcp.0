Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872884;
	b=3HZ4iWqLq0KMhy7guZBuyNUfoCsGj+Ik3I5epU1shUW2uAcg8hamW1RCnH8B934X/L2N
	 YqC00QIc3paE8PBxY8LackkT12f6ZSjXbs2K1RugbpS9KjWpRUG3qbqTOaXSuC+7MntxQ
	 HqP8PStpjGB5DQ610kzcHT+ZD/FhTKYr7dgtgVVGioEdxd2W5jH/Kg1oQ++5pSdaUCRYl
	 gBZKd3qpA+gleV/X1XOvdoZ2eCv48AIFQZME1hcw2KZ1yi8k9cc5HkPh1ZDD1ybJbnsVM
	 mBa//X1NQBZwFOMTnSV8EbMh8vVJ1HDU4SRao9h9b7Pi6bI+Nmw2JiA9nTvdWVaZjMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872884;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=P1jAr0dFFGzLCsIoSx+QDkWqoIdnBX3HICba95KNZ5Q=;
	b=yS3NlkDGHYHgKTMCTC6WW2gafKW5+BKKeapSEDqW0Ss7ruY5HDtR4IUvdk3biX/qfJo7
	 /1z1h/s6Cha9YUTKsxsvt5WC025Z9mKXUc1zWj60r4/z3C1P1hdTsIJVREqdXH8DogUWD
	 O2X7U7pTLCBTEGaZLOk2xzIWD5MAXGMdwd57dysXNThYkhCtJG3RBURNSIniS6CO7utcC
	 BdW6tr7h6Fm4UHh3h5mU7rZGnuqPWp2v1v4ksZn7Ui2vP+5BsNo6wrm7JY9HfCX8SM2cE
	 yvxxsVcI2Zdjjcq1kE+1J9DIYNdja8+uxh75T2A2tehYqrXXmxdkRj5+v7GMYma4Myw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jh4avp0A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA53606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jh4avp0A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55A0E1F00A12
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872884;
	bh=P1jAr0dFFGzLCsIoSx+QDkWqoIdnBX3HICba95KNZ5Q=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Jh4avp0A5w4JduvTSPFDax0AFZz/UzUD3SEtcPIsRxIOwct+Ckf+EUYmhvUPqlBgd
	 nS2kQTfmnB2ZrmKyQw+Ur6N7ntbxSBW8DNmrvqU6OyfuZEEMxZ5K13gCuOjN3UZNHs
	 noGdD1CEXIlUQxtw/Qm31Y4Ji58USlXQONyM6QBK/CaEmLqbVMbYfFdWxS14DzG2GE
	 5LZNlFM0tuDnAwuZku2bbrVe/SAFLXHpNBzpCo5qq1og3Nb9izT5oczJ/p4hjlwu4/
	 YboPZFBRAIv4b9EySeTPUx7ZEu8PTYzian8lMIHcTswA5AqiHePA65B31Tb94lAkW9
	 QHWVQb4Z8nKtg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v15 10/14] mptcp: fix RECVERR disable racing with errqueue splice
Date: Thu, 10 Dec 2026 11:21:03 +0800
Message-ID: <7265ac239bddda8a3ee892414eabd709fecd1c37.1796872674.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796872674.git.tanggeliang@kylinos.cn>
References: <cover.1796872674.git.tanggeliang@kylinos.cn>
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

mptcp_setsockopt_recverr() purges the msk error queue before taking
lock_sock(), but the subflow RECVERR bits are cleared later. In
between, a softirq error report can still splice an error skb to the
msk, leaving a stale error after IP_RECVERR/IPV6_RECVERR is disabled.

Purge the msk error queue again after the subflow sync, under
lock_sock(). Softirq splices are deferred while the socket is owned,
and run after the purge with the subflow bits already cleared.

Fixes: 61e0ad9e6b45 ("mptcp: propagate RECVERR sockopts to subflows")
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/sockopt.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
index 3391f7a9d983..95b1749095af 100644
--- a/net/mptcp/sockopt.c
+++ b/net/mptcp/sockopt.c
@@ -506,6 +506,8 @@ static int mptcp_setsockopt_recverr(struct mptcp_sock *msk, int level,
 
 	ret = mptcp_setsockopt_all_sf(msk, level, optname,
 				      KERNEL_SOCKPTR(&val), sizeof(val));
+	if (!val && (optname == IP_RECVERR || optname == IPV6_RECVERR))
+		skb_errqueue_purge(&sk->sk_error_queue);
 	release_sock(sk);
 	return ret;
 }
-- 
2.55.0

