Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455537;
	b=jxf2ZnKc2YK5I+UQsoGSi1S6RdAE7cQos1CDzFCgnJD1nooK2vM8lGjiX0w7Qyp49qKu
	 VImi0PvMjz3yN2Nr+kL4TjEoyz1hEYYfHLj4MaC/Zcu03TiRDAyUJPt0VxLgFUZfoyBgb
	 dHMSZN5vsfBqELrQBnMrC4iSEw660rOYDJF43Rq5x9+SH5Xwcr99pbvqfFV0X5S2F5NHn
	 S5/7cpMaYcoyn/ugO5sC1wsS5K1KLOC1D5Wc+x5icQCBHdp9ST6IhJ3V2stA2BQrJEgEp
	 Dm2oFKdzIdtkVwnFt+RFF1Xrx3RI/V1jbO2Iy/ycYhca/c0/AxT/0Ns/hjlBdeAeixg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455537;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Qrw0DD3+9z6TK8Mjyj+bl6ixeFXddhAQubwIQrrycsY=;
	b=TaCjhZeAPtMJJIBFrZ9Un3vr+tXvEAhbAQcy2dLDCAzKieTs+Rhk+2vyrV/4tGuNxgMT
	 XdJsmrgHWd6Km6PS49eV8DB18SfuJyEXiQkPg+9Dq2VamahDVnUH35P8pJmWMArv5Momn
	 8Ce2rc/l3ZipfE1ljubJLFFMbudg8oxXUoN00XpcqqglGFWjFT5/x4c3xCpb+we8Q7jpX
	 BDIsG7eC03nLjsz8rU1P9jGnCMMxPvJpXikM5aaGsbe8W1q/bJKmA/zAS6+mMQEU9bcEa
	 0swvvA6f3BdAhW6bJoZiq5NZBLNfp99w7QBhLCbXIv2MU14DnLBMWcD/dlSvG5xTwbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeTW3qgn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB427606A322
	for <mptcp@lists.linux.dev>; Sat,  5 Dec 2026 07:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeTW3qgn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90B971F00A12
	for <mptcp@lists.linux.dev>; Sat,  5 Dec 2026 07:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796455536;
	bh=Qrw0DD3+9z6TK8Mjyj+bl6ixeFXddhAQubwIQrrycsY=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=GeTW3qgnQlmAKqaIvAVC/GyqMAbCD4VvtNgXihISb9hYl0cW0SE/XeajTl5zi0Q0t
	 AbEDYyHd7p1ptA+7XoWD3IwshH5ts7MAkh4MFcfxktEGeGRZSVrfwZYyHQA4+UiLRu
	 pRkOs8WrcZAdJdO7bUTn3kP/j9jm8+tKscYV1CnGFQkwQPCjOeOB7nNP1P93ubKKd5
	 NPf6MBOa3XU4uhaOvqvD1mzs1Pw6TIH71a+hfy9dP9qs3AZyz/4CedABsM7W/tR+1D
	 LSRn14np0kiCRujmPEJGkh8MzXnb935x3Je6n/lYg5qhXWwo04tvaUMl3su46ACydH
	 aip1xGs7lsvZQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v12 2/4] selftests: mptcp: sockopt: check app_limited
Date: Sat,  5 Dec 2026 15:25:26 +0800
Message-ID: <39dc13872c6eafe41d7919d32ff1ba9d6fe36046.1796455402.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796455402.git.tanggeliang@kylinos.cn>
References: <cover.1796455402.git.tanggeliang@kylinos.cn>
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
when expect_all_features() is enabled and tcpi_delivery_rate is non-zero.

rate_app_limited starts at 1 (tcp_init_sock) and is cleared only by
non-app-limited rate samples. The preceding commit evaluates MPTCP-level
conditions in mptcp_rate_check_app_limited(), stores the result in
msk->app_limited, and calls tcp_rate_check_app_limited() on each
scheduled subflow during push. This marks outgoing skbs as app-limited
so rate samples don't clear rate_app_limited.

The tcpi_delivery_rate guard skips the assertion when no rate sample
was measured yet, where rate_app_limited would trivially still be 1.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 tools/testing/selftests/net/mptcp/mptcp_sockopt.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c b/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
index b8158a1198eb..e57d47747fa5 100644
--- a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
+++ b/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
@@ -635,6 +635,11 @@ static void connect_one_server(int fd, int pipefd)
 	do_getsockopts(&s, fd, total, total);
 
 	assert(s.mptcpi_rcv_delta == (uint64_t)total);
+
+	/* app-limited accounting only checked under EXPECT_ALL_FEATURES */
+	if (expect_all_features() && s.tcp_info.tcpi_delivery_rate)
+		assert(s.tcp_info.tcpi_delivery_rate_app_limited == 1);
+
 	close(fd);
 }
 
-- 
2.55.0

