Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802701;
	b=w4CSifg++aThtI6llT2iD1y8ij5BuyC+JEfo+jlZmpBYWTp1LJomCrnqp3CzI1CJZG3l
	 i9Pbhs76ODmpPYpM7v52Mq+Mi7P0/kYR+s02XU2BaWM4Uz/vlLYHV1Ge8X68NOI4y041y
	 Xwb+w3Kq09r+/ubI2hPJf2P2hUBiU2EhODkh3Q8L5EaTrlAIQ2FxNl7GF2WrNowL4PtLQ
	 2VmnGg/jv9Zm/45H1v7trMqijffSLNcdbyeOECVjaEsT2u0ggc/6GNRkPUOU4VJfn+g6Z
	 oln1zOy6LEpFQPskzZhDAibXViWWORLE1vuLXRtXVN69Kns92bN8I45yhTxomURESZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802701;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UTPhAL2U3rHE4F4WahZc+u1y2TRb5NtLYJcmycIfw1U=;
	b=ZwKFvTZ+n/+qRZddancBYpnsHOr864Zd/LqUUAX9QpJzRtxQ8p6QvLQ1juKWEaU02CE8
	 LtDkuNLg7PeN+0Wrac4VpXDlxb4C1Thq0dgL/6Lp0PMWXFhsKibH5LyRM0DE0eRP5PbPd
	 /HTMYIJ69a/fkbyvQ0EV+fISMv+X0bBrRypHW+/jFH10Hwj2Lwky6VlGOC5MRzJKf7avl
	 FYpWFgIrZLsD8pgYPoDlk1rP8uLx7ueVnxhuH3MYvBeZ/pVJhE3/l0TGSWZ1/oruz3dci
	 A8e6mJ4/sfwW1Lwyqx8Zzwxtxg1AaGpIdleLwnWyd9KYbislr/AZ76xfvvMRsGiM3Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=aqote7+0;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC733606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 07:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC733606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=aqote7+0
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796802695; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=UTPhAL2U3rHE4F4WahZc+u1y2TRb5NtLYJcmycIfw1U=;
	b=aqote7+0Ztd8aNi+YeomZ2ZUptUVQmq9XpLngfAus5OC3zbQpdzWuvU0UmRvW1tbUUiDhFThKUQkXl0xC/ej5sfHby1QrVmHG/0IrixjtS8hIbNY88XYckmnsALZU0mMOFOqGMOZRFsFqRFBJz6Qh2gt2Kk1L/OTPkTRc+oIfgA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=xiangzao@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XGsDkJ6_1796802685;
Received: from banye.tbsite.net(mailfrom:xiangzao@linux.alibaba.com fp:SMTPD_---0XGsDkJ6_1796802685 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 15:51:34 +0800
From: Yuanhe Shu <xiangzao@linux.alibaba.com>
To: Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org,
	mptcp@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	xiangzao@linux.alibaba.com
Subject: [PATCH mptcp-next] selftests: mptcp: sockopt: mask ECN bits when comparing IP_TOS
Date: Wed,  9 Dec 2026 15:51:24 +0800
Message-ID: <20261209075124.1872326-1-xiangzao@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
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

test_ip_tos_sockopt() sets a random DSCP value (rand() & 0xfc) with
setsockopt(IP_TOS) and expects getsockopt(IP_TOS) to return the same
byte. For SOCK_STREAM sockets __ip_sock_set_tos() preserves the ECN
bits already held by the socket.

mptcp_init_sock() marks the meta socket ECT through mptcp_ca_reset()
-> tcp_assign_congestion_control() whenever the default congestion
control sets TCP_CONG_NEEDS_ECN. That path does not consult
net.ipv4.tcp_ecn. The returned TOS then carries ECN bits that were not
part of the input, and the full-byte comparison fails:

  tos 5c != 5e socklen_t 1

Compare only the DSCP bits. Mask tos_out with 0xfc, the mask already
applied to tos_in at generation time.

Fixes: edb596e80cee ("selftests: mptcp: check IP_TOS in/out are the same")
Signed-off-by: Yuanhe Shu <xiangzao@linux.alibaba.com>
---

Reproduced on 7.4.0-rc6 with net.ipv4.tcp_ecn left at its default
value of 2, by making DCTCP the default congestion control (needs
CONFIG_MPTCP and CONFIG_TCP_CONG_DCTCP):

  # sysctl -w net.ipv4.tcp_congestion_control=dctcp
  # ./mptcp_sockopt.sh
  ...
  tos 5c != 5e socklen_t 1

  03 SOL_MPTCP sockopt v4                              [FAIL]
  not ok 3 - mptcp_sockopt: sockopt v4 # time=57ms

 tools/testing/selftests/net/mptcp/mptcp_sockopt.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c b/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
index b6e58d936ebe..2de3524a3dca 100644
--- a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
+++ b/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
@@ -748,7 +748,8 @@ static void test_ip_tos_sockopt(int fd)
 	if (r != 0)
 		die_perror("getsockopt IP_TOS");
 
-	if (tos_in != tos_out)
+	/* Stream sockets preserve ECN bits; compare only the DSCP bits. */
+	if (tos_in != (tos_out & 0xfc))
 		xerror("tos %x != %x socklen_t %d\n", tos_in, tos_out, s);
 
 	if (s != 1)
-- 
2.43.7

