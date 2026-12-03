Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291191;
	b=pDqo8xVM6NDkR8WJcVxfusgaUUh0jwpqwHz8njhzJHvf7ik3UNZIkRS4oMREueyXiYsQ
	 4AA6dzTgwTB1woGZohVIMFo2cpdD07oHu8o6Gv52DfQWytoC/a1RTeLFKo4R8fbmTq98X
	 A8zmKjCIWP4MWwvdKIqi2rA6lN0/bn40yWVMXjLsrJxMJUY+zhf7sdlmYpkMjPHsUsi46
	 K4C+uIuTGgmZEB1/kbtSiFvOkoAWenHlvWUcWV/0sr+l7WL052yDxNwnML9ZtLqKXDwj1
	 8Rq4TxkoVjAHMpt0i03gQ8mwyJItU394U4/a4+asC9MG3bMgAyedwXfxJ9jSJedvxlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NeIyrp79Cdpnqnw0f3in5D569diuQsrqjvrXlLXFDI8=;
	b=FC/tMcTt/q6vsIaCE23j6AjAPPTecnNY7SVX3N470D++GyALZwAVk6bU9bI0X99KrVgW
	 X7Ok2Qk/hNWWQsvAK52AZ0JTVZH2X/SfNEBYMMLBwm8P84OMw62cUg8S31O/Y9H+m4bmk
	 UYJjgSj5Pi/ZUD97aYxu6evto9wrswfN8Sb9vtAwupvcXTf1dV2BtOLvHYwouHt7G9uUn
	 pisun4jQp7KOwjSULVHlacqUo3cLSMQeJkhY5nOEkTRQuFFFZ9zpKe0GbnG0IL4LL0Suw
	 A5uoipdwhoMZ3f3rkcApIiEeLX4OMlcu0Z9Xd6S9xcuXQXZ1BdnPROweac7M5OB0XSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQYhApE9;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3951606A33F
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 09:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3951606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQYhApE9
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cde827b7b95so5250195a12.0
        for <mptcp@lists.linux.dev>; Thu, 03 Dec 2026 01:46:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291190; x=1796895990; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NeIyrp79Cdpnqnw0f3in5D569diuQsrqjvrXlLXFDI8=;
        b=eQYhApE9KGqnBBQynFK/EH/rpdDpQ7SAEr8SHJNIYNa37aP02sos2TZds6QYNeMP8O
         WUPdYte/XB0m/W1KSv2704D+nn/Ud2Kwa/uqme5hfpaQNX5W8d5h2Lbf+XmdadJ3WsYu
         X8btgnsHeywl4+dSFB+MQgk4QzXMY+s0mlzm5tNv01gcTdLRSeK3f+FujrgfScVGFh5a
         6Cj1NKl1VvN20nGi8yzvTD4ttU0LoK+MFPLVLiNc689FOICb245LBuvV2zg39til1kvc
         4yF4nhwsR+MoRdFI7CP2jI6xH8WEE5LsRUmE6TRn0mf0xdBwOd5O2ucZGTAztPoF/y1X
         d1kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291190; x=1796895990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NeIyrp79Cdpnqnw0f3in5D569diuQsrqjvrXlLXFDI8=;
        b=tsFapSW0FfU4iNlm5cRZBSGqVTctyQBvgr+SAMaXAyzbdcjAFmTgMis8DjhwPF8LAm
         QCtfyaIhsv7SlA7URZPDxtCGivCm1KAl9/DvW/KKvfBopFj5yOQYn9JH9Br9ElgampB9
         6O9dkMnF/J4wZToqZtGmNKNIBUY05YbOsjJDWSEwGcPYxNAQ+jQa0XCQrlO1HiPzxwFt
         upJHaJ1MosJ0HCf6yNiUIxGVZ/TQgvCDLE6z4c6On2mGmvto7pw+UzfMn716HusVQ1qn
         HVwYc3ne6sGBHDE2uvxVI4zp/q0gtyKpBJyVV8DCwACc/Bb3G63P4tdmWXkg2vdySAfp
         XPoA==
X-Gm-Message-State: APuU4Z/mgPtvZYdYUOYuu9v6171fEX5jwW4+zK5SkcCs6eV2lOoS6EP9
	q/+sZMVh6tuUuoGNH4ehMADOtkUs0CXH3blg210O0Cpk4HAI/COTKdUCj6tHB49677Q=
X-Gm-Gg: AZFdTZeKi7jvVKsfLvKID4jtWCYJZ7D2VjobvQdHWxHFqUCt7ajDBakhipTL+GL34Q7
	dwETCmIdavUYZ87WJSufgpDHXDoWRmBYTzoFBhVtDZR3puaU5Yl8FkJAX2HztP0L8wrC8Z0QIV2
	kDj6TWGvxB4SeSVsj8Zl/ylwJ38B3/ZQBdPL+oHH86k93agOHBGZD+CEy752MxuJDdNPIuSpb6B
	ojNvZ88dDu0Nu8G0k0Sy2eR2T0us21rYprhEfl2GDU4gbbyimyh0qV6QoZFqNHHZqY0XSVr+aWb
	YH2dKjfN1snT0pvhwYbgE5iKiXB45NJHSgJKNVeTb2X3FDlxHVQEfRj0HgSUweTdnRDv4vJphNP
	3BzfOGq3dGOgcmv7Dz3pOcHV3dHOQA7PIyjT7k4GxJAkCq1sJhFeBiWWgQOj0ZGJJFKX0u3lqS7
	t49xpwWlTuAMWiUg+LCHm0T0jAVpX181ZVch9lpsy331YPMmhxdI7ng6JqIz1HJo/50818ubO4F
	aWFwLXIQ3awHO3PgQ8E5z1EqJ8OirujVXSS8WdOvNV0hTPJkcSBBXmwRrdY8QZlDccbfDWlWB0Z
	amf60qbJYbD0hz48o244XQRbzCmCbitRXe84w8KOXMw9PpglCKnGHbQhOmbgDh0dY0GSLL0vSmj
	lvXPgQQVkgCEcKb9urlSCkMQ9fZECwO98jIEesM0=
X-Received: by 2002:a17:90b:1e4f:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b535eb5fadmr21067029a91.27.1796291189887;
        Thu, 03 Dec 2026 01:46:29 -0800 (PST)
Received: from zibuyu-fedora ([38.255.17.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5d0e49285sm1517489a91.11.2026.12.03.01.46.28
        for <mptcp@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:46:29 -0800 (PST)
From: zibuyu <zibuyu423@gmail.com>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next] selftests: mptcp: cover mixed accepts on one listener
Date: Thu,  3 Dec 2026 17:45:03 +0800
Message-ID: <20261203094509.3382752-1-zibuyu423@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The socket option test handles one MPTCP connection per listener. It
leaves the passive TCP fallback path untested when other children of
the same listener negotiate MPTCP.

Connect an MPTCP client, a TCP client and another MPTCP client to the
same listener. Keep all three connections open, check SO_PROTOCOL on
each accepted socket and verify that it reads its own client's byte.
The existing socket option test runs this sequence for IPv4 and IPv6.

OpenAI Codex generated the test and ran the socket option selftests.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/426
Signed-off-by: zibuyu <zibuyu423@gmail.com>
---
 .../selftests/net/mptcp/mptcp_sockopt.c       | 53 ++++++++++++++-----
 1 file changed, 41 insertions(+), 12 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c b/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
index b6e58d936ebe..5c027f7d43a7 100644
--- a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
+++ b/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
@@ -26,6 +26,7 @@
 
 #include <linux/tcp.h>
 #include <linux/compiler.h>
+#include <linux/kernel.h>
 
 static int pf = AF_INET;
 
@@ -703,22 +704,49 @@ static int xaccept(int s)
 	return fd;
 }
 
-static int server(int pipefd)
+static void test_mixed_accept(int listener, const char *addr, const char *port)
 {
-	int fd = -1, r;
+	static const int protos[] = { IPPROTO_MPTCP, IPPROTO_TCP, IPPROTO_MPTCP };
+	int clients[ARRAY_SIZE(protos)], accepted[ARRAY_SIZE(protos)];
+	size_t i;
 
-	switch (pf) {
-	case AF_INET:
-		fd = sock_listen_mptcp("127.0.0.1", "15432");
-		break;
-	case AF_INET6:
-		fd = sock_listen_mptcp("::1", "15432");
-		break;
-	default:
-		xerror("Unknown pf %d\n", pf);
-		break;
+	for (i = 0; i < ARRAY_SIZE(protos); i++) {
+		char tag = 'A' + i;
+
+		clients[i] = sock_connect_mptcp(addr, port, protos[i]);
+		accepted[i] = xaccept(listener);
+		if (write(clients[i], &tag, 1) != 1)
+			die_perror("write client tag");
 	}
 
+	/* Check each child while the negotiated and fallback sockets coexist. */
+	for (i = 0; i < ARRAY_SIZE(protos); i++) {
+		int proto;
+		socklen_t len = sizeof(proto);
+		char tag;
+
+		if (getsockopt(accepted[i], SOL_SOCKET, SO_PROTOCOL, &proto, &len))
+			die_perror("getsockopt SO_PROTOCOL");
+		if (proto != protos[i])
+			xerror("accept %zu: got protocol %d, expected %d", i, proto, protos[i]);
+
+		if (read(accepted[i], &tag, 1) != 1 || tag != 'A' + i)
+			xerror("accept %zu: did not receive its client tag", i);
+	}
+
+	for (i = 0; i < ARRAY_SIZE(protos); i++) {
+		close(accepted[i]);
+		close(clients[i]);
+	}
+}
+
+static int server(int pipefd)
+{
+	const char *addr = pf == AF_INET6 ? "::1" : "127.0.0.1";
+	const char *port = "15432";
+	int fd, r;
+
+	fd = sock_listen_mptcp(addr, port);
 	r = write(pipefd, "conn", 4);
 	assert(r == 4);
 
@@ -726,6 +754,7 @@ static int server(int pipefd)
 	r = xaccept(fd);
 
 	process_one_client(r, pipefd);
+	test_mixed_accept(fd, addr, port);
 
 	close(fd);
 	return 0;
-- 
2.56.1

