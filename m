Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449396;
	b=sRxBhDMPG4nZxNBaEW8SB5qIzS0pT3r3NTRUN2kp0AVSjiSEBMmPCsX8ccod68Qw/Nr9
	 UQNqasduB6z/R7y0PFJKXH77I7IQVRJkkRcIuhh5bO4ojjm1LrqJ5dLZnI+QurMioriwr
	 6rEnAB104klVcCx5aaO157EtTJAHuqFfQRJoW0JztThtzgXlJyPY5uduQxyjpRqV8KFgO
	 u+cNJES8TOIOsPXqu8cJi7aksMzoRunlVYKNE7qpC1VePCLll4DzaWFTI3dTO8OrV8c3w
	 a5+AxPYAK5varAsGstyt4d4N0jd1zaIgFBtrjGS80D0qpvbWf5zTeGyeXzoG+ek0XuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449396;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=+YfsBlJoZk4HERUgHXFvIlR6GwepBXLjGTYshBk9uds=;
	b=begzK474I0nFHHtBv1GdVvqdWJ0Tqmky61VD39bXw3HRR/6JxhVB6XQvZgkKUH+4GebJ
	 xgEhPE+7VSFlpahk9oIzrYpzzIKwcHBtrkK5rf+k7Q+t2NMw0m+lBVX23N6nv4GnZY2wb
	 8brmmf7cvZ+T0dGFbw4pqQnoblVGFSYOdeFL4J3Vs7tYr7SfQnT/lHLFSYi0qwkiYaeLq
	 o57uYK1o6a18f8ylFKENQQHA/wkkjKwIpLKGJngjI6v8ZabJ68NWoSRTSOs0yt7CmV/xv
	 QjjZYZ4MBGeAmseligi9y/xQ9wtzRm4uFumHXYs8AE4kqOiF0b570nNec442Efto9fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NGmLPKzq;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B3B606A322
	for <mptcp@lists.linux.dev>; Sat,  5 Dec 2026 05:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49B3B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NGmLPKzq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=+Y
	fsBlJoZk4HERUgHXFvIlR6GwepBXLjGTYshBk9uds=; b=NGmLPKzqGRLAWaVxZc
	yWhrbbB/yR9/EieEEnjtj5OlsKhclhiH6zfs7r4xgI6nzvgjEny+Q37vbFc4L6h/
	uUn02Jv+uIrKAlzTu0Vh8IwC1gaWqP8YMacXRvOaikJH5ADpLg3LADSiFJb4LXaN
	XTwuNf6XqVds4/0QM3izswizc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3fzdRpBNrXQTdNQ--.56264S2;
	Sat, 05 Dec 2026 13:42:42 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: matttbe@kernel.org,
	martineau@kernel.org
Cc: geliang@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	mptcp@lists.linux.dev
Subject: [PATCH] mptcp: reject negative MPTCP_INFO lengths
Date: Sat,  5 Dec 2026 05:42:41 +0000
Message-Id: <20261205054241.2964578-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3fzdRpBNrXQTdNQ--.56264S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruw18XF13AFW8uFWfCr4DJwb_yoWkXrg_Cr
	ZYyr9xGr4kW3Z8Ja1kC3yFqrWfGas8C34vg397X3y7CF18Cr4FvryxJ3s5CF1xGF17Gr97
	Wr9aqrW3uw1Y9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1jYLJUUUUU==
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RPc6msTpFNSBgAA3P


mptcp_getsockopt_info() reads optlen as a signed int but converts it to
unsigned int in min_t(). A negative value therefore selects the full
MPTCP_INFO structure instead of being rejected.

Reject negative lengths before the zero-length check and unsigned
conversion.

Tested on x86_64 with QEMU TCG. Negative lengths return -EINVAL without
changing optlen or the output buffer; nonnegative length controls pass.

Link: https://gist.github.com/shaos26/a719048f273e0e3bd14b1fb9feee1e4a
Fixes: 55c42fa7fa33 ("mptcp: add MPTCP_INFO getsockopt")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 net/mptcp/sockopt.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
index fcf6feb2a9eb5..84d9ce2a9ba81 100644
--- a/net/mptcp/sockopt.c
+++ b/net/mptcp/sockopt.c
@@ -1038,6 +1038,8 @@ static int mptcp_getsockopt_info(struct mptcp_sock *msk, char __user *optval, in
 
 	if (get_user(len, optlen))
 		return -EFAULT;
+	if (len < 0)
+		return -EINVAL;
 
 	/* When used only to check if a fallback to TCP happened. */
 	if (len == 0)
-- 
2.34.1

