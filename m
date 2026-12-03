Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281245;
	b=GtFhAIMpnPlR9QKDwt+P1PlULj1n4mh8FJkcdoqBgbAmFLfOgecAIZKa117p1C5sFuoi
	 U6YL2A+2pEEoMSPUXU0B6pjjH3hfk2hK9qBotXPjeniij9y88xMGmKOeTLxWrKL75q/8X
	 1v0HlyRfqtOqIVGOLV2x4rGT2qWoe7+6CBA1mbaLC86XGiN8BcPa6sms8m2hTKHI/ZoMx
	 /KDrGmq48PNWeKu4wuziMw2Ux8ob6CO/ID6/sV+6gx/pwZaLxieWgdFrKkkuwsz2BPbMw
	 WOvj0pTsw90fewcltyYzTWl99Kc1FqW0EIL/BkXcysMI9B882rVDYTjtYAtmS926cIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281245;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=e7/AQvbL0RB5QKtUrdWiQzH1NQ+LHuY6EI74x4sNEwk=;
	b=lNdLw1cXrYl+XKV+AOGTDEZ9l0pxQ0wWKv3Pfqwiz8Upm8YuIW/Knv7upTEX+TNaw6iS
	 Vui+MvROppcYMvmDkoHin2BflROiDrqLyHZktH0I2ofyoH4j1Ais4hUPOsDNKGXyx8PhB
	 eH+CkHJYtjZhQE+AmO+sjtp5RnR0tP0QJPtS70oSk16XooRNRIBQyypGTLpu/Dlr3b0Tg
	 4OaKqGV2AtuygErt/Jo3vQZth6eDVmz84+XdY04gEST2Q2rDg1d91B4+Fn+m1Bl5pxwhc
	 0Udvm3/rsqaaVJxZU8JDudpm4tqRHyOH2qtli+8YZvWZqyWP1RaEbrIESI58FHGZsDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpHfICcL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9D7606A338
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 07:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpHfICcL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E705F1F0089A
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 07:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796281245;
	bh=e7/AQvbL0RB5QKtUrdWiQzH1NQ+LHuY6EI74x4sNEwk=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=UpHfICcLvVNImK6lYNw5zfCaaYmHmv1S/Z4ZVLKGyzM7ryRELdU24d+lCnD+p1ZWz
	 s/5XWqabIetE/fBNdftM7cZkOR8RbN+JPv8Jz1dMPmBEogBnn4TB9l85Ne4fLKk7gP
	 aKMSD1AvUgEqE+Q8e8+pJHNGv4SOvRJu61a4pnyW3xexjLIlmbtBlBsskzAJw1Ih2F
	 l+fXn73bLAp7dXEnlZoClsdyKvNUwFJ3B5QVIo5EEdHmMHuwWylH+/4Jb6CCdgAWVu
	 vFwVdThZz/iyZ9FNo1PBt/2w8pyJsw1TQeU39eZwJIP4gbFqLMbXdf5Em9f91kD6aL
	 BQFl3nmMW64Tg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v10 2/4] selftests: mptcp: sockopt: check app_limited
Date: Thu,  3 Dec 2026 15:00:30 +0800
Message-ID: <7ecf3c9c0a9cb09839f7c17559edc8afa32466ac.1796281059.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796281059.git.tanggeliang@kylinos.cn>
References: <cover.1796281059.git.tanggeliang@kylinos.cn>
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

After a small data exchange, assert tcpi_delivery_rate_app_limited == 1
and tcpi_delivery_rate > 0 when expect_all_features() is enabled.

rate_app_limited starts at 1 (tcp_init_sock) and is cleared only by
non-app-limited rate samples. The preceding commit evaluates MPTCP-level
conditions in mptcp_rate_check_app_limited(), stores the result in
msk->app_limited, and calls tcp_rate_check_app_limited() on each
scheduled subflow during push. This marks outgoing skbs as app-limited
so rate samples don't clear rate_app_limited.

The tcpi_delivery_rate > 0 check confirms a rate sample was actually
measured, not just the initial value of 1.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 tools/testing/selftests/net/mptcp/mptcp_sockopt.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c b/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
index b8158a1198eb..f5605c7f3b99 100644
--- a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
+++ b/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
@@ -635,6 +635,13 @@ static void connect_one_server(int fd, int pipefd)
 	do_getsockopts(&s, fd, total, total);
 
 	assert(s.mptcpi_rcv_delta == (uint64_t)total);
+
+	/* app-limited accounting only checked under EXPECT_ALL_FEATURES */
+	if (expect_all_features()) {
+		assert(s.tcp_info.tcpi_delivery_rate_app_limited == 1);
+		assert(s.tcp_info.tcpi_delivery_rate > 0);
+	}
+
 	close(fd);
 }
 
-- 
2.55.0

