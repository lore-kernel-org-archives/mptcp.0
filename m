Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309579;
	b=4+r6vMmYnZREgIdLEbeDMApkz3pb5Pzdt/Ben602R+0jO/5dMITT2on0l4HRpY1SyD3m
	 /yC+9+xPkLvurdokGjo02OEX32fx7VIdlZIXzRLVA+EvdueDLtXfVvxnWGZWFdnV7cn0Z
	 Ql8evexlhZnKMZn3XjG/FV2iALsnKWQgNt8IYG1IKr3ZDosW+Cw5F3QT635ckPfzYWcFT
	 MCvX33JThf+uhmffMMRUr64MSvlrT8NE2hkZ5IvctOF0cZ0BxfVX2+f2IuvINYMxOZyvg
	 KkhGnj9N/aeIlHksrDGPh1GqfBTZZaJ+CWfHt6Uqss+y3k7SoDwhkhnCV3pRYRnkDtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lYZowoxzirwroujtj08kdZyBs6uF6XL7lU3vZ+8AlKQ=;
	b=dP5GZcntPEc+TedywBg3tkWWtwJ8srZaug9/ohH6SAT98zRQ7RSYXQKcBtOgqK1vLUFA
	 7I8cm2kAW7TrgUIJbFzQ+rRSy8yDi4MaeCMNE1F7ZNGr9hkn3Xtl4/wUc1KI9NNv1PDeC
	 FncMUThXqK384cqPYe/fPi+w0DWqVWQP/74rbcSK1wu3TkiPYOi10qhQRHXDWLe7lzL3o
	 ChlBgZ5b+95SrVV/vpkTq6pBIrP7162KPwjIbnM7fCG5i0bE0jTT/Io+v+jGXnD81S4j9
	 jHAVwO8kHMHL0/mkmdlEFddFfakuWwU6iK5u/I3zXwwGaJF/lv3gvygzC0UfoGY96Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=THGPOW94;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A9E606A330
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 14:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79A9E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=THGPOW94
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f045b921caso84010195ad.3
        for <mptcp@lists.linux.dev>; Thu, 03 Dec 2026 06:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309579; x=1796914379; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lYZowoxzirwroujtj08kdZyBs6uF6XL7lU3vZ+8AlKQ=;
        b=THGPOW94pbF9Vn56Nso87waK8bzmiqtfnonboR7Ut4t4l4j9kw5dLTxvVP4BCdcrJZ
         ipCc5stB2QzJB12cJRayO55Pl3il8UuuBvf+ETLGGT5auxCb1cV/D2KDZyDykfTUfxRp
         lnijz+DY3FP9N4t2msr5CnNnKs1SkWRJlVPtrhmhg0SfAjH0dX2Cdf+UgdfjU61st/IZ
         ffI+QWrXy2IW1Z5eqW2Pp0HQkwPiVTz4fyCSRFCciksldJuGoFjhC7pUbIbm4sT/pCri
         anOQ+DtEocjIhr0m9yNUUfJpmg9gDPeS8FNO0hpFMQZQJ+Vsh7hsDlwE44DroK7D5tPg
         kkUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309579; x=1796914379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lYZowoxzirwroujtj08kdZyBs6uF6XL7lU3vZ+8AlKQ=;
        b=Eo0rmCROBSc6jOM/aHEPPyq95rtN4XuNNJ5KNoMDHFNiDPakyvlfQvCJDNx6gL3yoJ
         dv3btarA/wM8+1sK4EjFd2AHKX3+uvzwaQr1NTOCm++0FimvBPLpsFqnSyQ/PnUiJZXE
         AndFaTZ2bDrJo+8I0Z2gWImddJOZk0r6RNvFJL06vJqID7ofSnjf3V/ZH1/OvlZWMAZH
         XkJbYywkK+9rqtvyAvfRkVdbn8Dqb/s4curMNxvAncPcj+/LnbyM1K3oAwfpIV4Tbupf
         aoqoQmSGMAhtJ1zOp7it/ssN++Lug5aprVyGBK1zmBZAj3HlxGFg7vUzyA16acuSod2r
         /zLw==
X-Gm-Message-State: APuU4Z8LEGcG2NUzbRksUQ7+yJiA14AKBmjz0RMLQppZQKBLIG7jAbf7
	LJjwYpXnkgb7sMGQpaDha8b+ZgvzF3NAkEUCmUA+8jsFqScXCN2UA6k1vKkGvA==
X-Gm-Gg: AZFdTZfNQqCotR8rhNXF7MeAGZW+xGNcogjviwTYtXNxxwIBd3p3aEMCxUEsVsN5j5e
	0lYIie+gJAfl1eYnLI2WgEj4+1OTjoxxdO4+/bhg+Bhps1Cy61g3UOoH9r0+kEMuhtUU2AY51JZ
	KdLtsq8IZKA8cTsK2gBBTQQFI+8pCcVPE9AOP0xl3xXUCpB5urqASX9V/JvZgkHxagHe74Wv6Bk
	my6d/k+eVHbHsuw1ujOSkeTm5InP4j3lTtwgDLzbOgX1ATwtgTgTTUlJ+j2P5+6La1nus0isxyd
	RP8bVycZFyweiJmXGOh+c9X4au5KNZkS2wNzswDfUgTmTDO24zOPeJE/NgqxYKzaQH+GWuVed+U
	rEDM5J8CY69bBMG/c2/fwhBEXL7wZxc6XKN01Ex90JqX0LnVz6ze3sA8oAmdCfJu+RSOfl/uWB/
	9QAIdTonR2866jgem8JMbCJlXYBYWpS8BbV33bsDo7QMWqQCB1eanzDwlbirY0W8akgH9JLVIxC
	m98zpos4ZAL+sbtDazwGyH4UZFC5NYyMhkacyYXiIyeIMJ/Jn7xCAj8pAaz3YxKO1M7MMUx3I3A
	kWYgddnzMEbAcNjbAW9YiwuWwZ9mKeA+pSGGfh/6HOKw/uMsX6OE6vI5n/4WRzyKsqxDHXh+ba0
	PUADlIsXQQ5ib+/ctnB4ezWmv2QZTr2/5mEaQ9uzNYorulj65bNSZ/gUZe7Yc
X-Received: by 2002:a17:903:4586:b0:2ef:e547:e0cd with SMTP id d9443c01a7336-2f03f1707d4mr484616625ad.31.1796309578217;
        Thu, 03 Dec 2026 06:52:58 -0800 (PST)
Received: from zibuyu-fedora ([38.255.17.51])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0ff28fda8sm121226625ad.56.2026.12.03.06.52.56
        for <mptcp@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:52:57 -0800 (PST)
From: Ruilin Mao <zibuyu423@gmail.com>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next 2/2] selftests: mptcp: exercise socket option propagation and behavior
Date: Thu,  3 Dec 2026 22:52:42 +0800
Message-ID: <179630953225.20.15369199654780650380.mptcp-525-0002@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179630953224.20.3586549954582163150.mptcp-525-0000@gmail.com>
References: <179630953224.20.3586549954582163150.mptcp-525-0000@gmail.com>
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

The SOL_MPTCP tests query connection statistics, but do not check
whether listener options reach the TCP socket underneath. Accept a
plain TCP peer on an MPTCP listener to observe the effective values
on its fallback child. Set SO_LINGER both before creating the first
subflow and after listen(), and check the EOF or reset at the peer.

Cover congestion control, device binding, buffer sizes, freebind and
SO_DEBUG on fallback children. Check deferred accept with and without
data, IPv6-only binding, and integer socket options. On negotiated
MPTCP connections receive software timestamps using both supported
SO_TIMESTAMPING_NEW input sizes.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/525
Signed-off-by: Ruilin Mao <zibuyu423@gmail.com>
---
 tools/testing/selftests/net/mptcp/.gitignore  |   1 +
 tools/testing/selftests/net/mptcp/Makefile    |   2 +
 .../selftests/net/mptcp/mptcp_sockopt_test.c  | 348 ++++++++++++++++++
 3 files changed, 351 insertions(+)
 create mode 100644 tools/testing/selftests/net/mptcp/mptcp_sockopt_test.c

diff --git a/tools/testing/selftests/net/mptcp/.gitignore b/tools/testing/selftests/net/mptcp/.gitignore
index 833279fb34e2..f5d0e64e152f 100644
--- a/tools/testing/selftests/net/mptcp/.gitignore
+++ b/tools/testing/selftests/net/mptcp/.gitignore
@@ -3,5 +3,6 @@ mptcp_connect
 mptcp_diag
 mptcp_inq
 mptcp_sockopt
+mptcp_sockopt_test
 pm_nl_ctl
 *.pcap
diff --git a/tools/testing/selftests/net/mptcp/Makefile b/tools/testing/selftests/net/mptcp/Makefile
index 22ba0da2adb8..a4c2a611dd5e 100644
--- a/tools/testing/selftests/net/mptcp/Makefile
+++ b/tools/testing/selftests/net/mptcp/Makefile
@@ -19,6 +19,8 @@ TEST_PROGS := \
 	userspace_pm.sh \
 # end of TEST_PROGS
 
+TEST_GEN_PROGS := mptcp_sockopt_test
+
 TEST_GEN_FILES := \
 	mptcp_connect \
 	mptcp_diag \
diff --git a/tools/testing/selftests/net/mptcp/mptcp_sockopt_test.c b/tools/testing/selftests/net/mptcp/mptcp_sockopt_test.c
new file mode 100644
index 000000000000..48ca5522ed0b
--- /dev/null
+++ b/tools/testing/selftests/net/mptcp/mptcp_sockopt_test.c
@@ -0,0 +1,348 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <arpa/inet.h>
+#include <linux/net_tstamp.h>
+#include <linux/errqueue.h>
+#include <net/if.h>
+#include <netinet/tcp.h>
+#include <poll.h>
+
+#include "../../kselftest_harness.h"
+
+#ifndef IPPROTO_MPTCP
+#define IPPROTO_MPTCP 262
+#endif
+
+struct listener {
+	int fd;
+	union {
+		struct sockaddr sa;
+		struct sockaddr_in v4;
+		struct sockaddr_in6 v6;
+	} addr;
+	socklen_t addrlen;
+};
+
+FIXTURE(sockopt) {
+	struct listener server;
+};
+
+FIXTURE_VARIANT(sockopt) {
+	int family;
+};
+
+FIXTURE_VARIANT_ADD(sockopt, ipv4) {
+	.family = AF_INET,
+};
+
+FIXTURE_VARIANT_ADD(sockopt, ipv6) {
+	.family = AF_INET6,
+};
+
+FIXTURE_SETUP(sockopt)
+{
+	self->server.fd = socket(variant->family, SOCK_STREAM, IPPROTO_MPTCP);
+	if (self->server.fd < 0 && (errno == EPROTONOSUPPORT ||
+				   errno == ENOPROTOOPT || errno == EAFNOSUPPORT))
+		SKIP(return, "MPTCP unavailable for address family %d", variant->family);
+	ASSERT_GE(self->server.fd, 0);
+
+	if (variant->family == AF_INET) {
+		self->server.addr.v4.sin_family = AF_INET;
+		self->server.addr.v4.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
+		self->server.addrlen = sizeof(self->server.addr.v4);
+	} else {
+		self->server.addr.v6.sin6_family = AF_INET6;
+		self->server.addr.v6.sin6_addr = in6addr_loopback;
+		self->server.addrlen = sizeof(self->server.addr.v6);
+	}
+}
+
+FIXTURE_TEARDOWN(sockopt)
+{
+	if (self->server.fd >= 0)
+		close(self->server.fd);
+}
+
+static void start_listener(struct __test_metadata *_metadata,
+			   struct listener *server)
+{
+	ASSERT_EQ(bind(server->fd, &server->addr.sa, server->addrlen), 0);
+	ASSERT_EQ(listen(server->fd, 1), 0);
+	ASSERT_EQ(getsockname(server->fd, &server->addr.sa, &server->addrlen), 0);
+}
+
+static void connect_pair(struct __test_metadata *_metadata,
+			 struct listener *server, int protocol,
+			 int *client, int *child)
+{
+	int accepted_proto;
+	socklen_t len = sizeof(accepted_proto);
+
+	*client = socket(server->addr.sa.sa_family, SOCK_STREAM, protocol);
+	ASSERT_GE(*client, 0);
+	ASSERT_EQ(connect(*client, &server->addr.sa, server->addrlen), 0);
+	*child = accept(server->fd, NULL, NULL);
+	ASSERT_GE(*child, 0);
+	ASSERT_EQ(getsockopt(*child, SOL_SOCKET, SO_PROTOCOL, &accepted_proto, &len), 0);
+	ASSERT_EQ(accepted_proto, protocol);
+}
+
+TEST_F(sockopt, linger)
+{
+	static const struct linger cases[] = {
+		{ .l_onoff = 1, .l_linger = 7 },
+		{ .l_onoff = 1, .l_linger = 0 },
+		{ .l_onoff = 0 },
+	};
+	int child, client;
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		struct linger got;
+		socklen_t len = sizeof(got);
+		char buf;
+
+		ASSERT_EQ(setsockopt(self->server.fd, SOL_SOCKET, SO_LINGER,
+				     &cases[i], sizeof(cases[i])), 0);
+		if (!i)
+			start_listener(_metadata, &self->server);
+
+		/* A fallback child inherits its options from the TCP listener. */
+		connect_pair(_metadata, &self->server, IPPROTO_TCP, &client, &child);
+		ASSERT_EQ(getsockopt(child, SOL_SOCKET, SO_LINGER, &got, &len), 0);
+		ASSERT_EQ(len, sizeof(got));
+		ASSERT_EQ(got.l_onoff, cases[i].l_onoff);
+		if (got.l_onoff)
+			ASSERT_EQ(got.l_linger, cases[i].l_linger);
+		close(child);
+
+		if (cases[i].l_onoff && !cases[i].l_linger) {
+			ASSERT_EQ(read(client, &buf, 1), -1);
+			ASSERT_EQ(errno, ECONNRESET);
+		} else {
+			ASSERT_EQ(read(client, &buf, 1), 0);
+		}
+		close(client);
+	}
+}
+
+TEST_F(sockopt, congestion)
+{
+	static const char reno[] = "reno";
+	static const char invalid[] = "no-such-tcp-cc";
+	int child, client;
+	char name[32];
+	socklen_t len;
+
+	/* Exercise an existing TCP subflow and verify its fallback child. */
+	start_listener(_metadata, &self->server);
+	ASSERT_EQ(setsockopt(self->server.fd, IPPROTO_TCP, TCP_CONGESTION,
+			     reno, sizeof(reno)), 0);
+	ASSERT_EQ(setsockopt(self->server.fd, IPPROTO_TCP, TCP_CONGESTION,
+			     invalid, sizeof(invalid)), -1);
+	ASSERT_EQ(errno, ENOENT);
+
+	connect_pair(_metadata, &self->server, IPPROTO_TCP, &client, &child);
+	len = sizeof(name);
+	ASSERT_EQ(getsockopt(child, IPPROTO_TCP, TCP_CONGESTION, name, &len), 0);
+	ASSERT_STREQ(name, reno);
+	close(child);
+	close(client);
+}
+
+TEST_F(sockopt, rx_timestamp)
+{
+	const struct so_timestamping opt = {
+		.flags = SOF_TIMESTAMPING_SOFTWARE | SOF_TIMESTAMPING_RX_SOFTWARE,
+	};
+	int child, client;
+	char byte = 't';
+	unsigned int i;
+
+	start_listener(_metadata, &self->server);
+	for (i = 0; i < 2; i++) {
+		union {
+			struct cmsghdr align;
+			char buf[CMSG_SPACE(sizeof(struct scm_timestamping64))];
+		} control;
+		struct iovec iov = { .iov_base = &byte, .iov_len = 1 };
+		struct msghdr msg = {
+			.msg_iov = &iov,
+			.msg_iovlen = 1,
+			.msg_control = control.buf,
+			.msg_controllen = sizeof(control.buf),
+		};
+		struct scm_timestamping64 ts;
+		struct cmsghdr *cmsg;
+		socklen_t optlen = i ? sizeof(opt) : sizeof(opt.flags);
+
+		connect_pair(_metadata, &self->server, IPPROTO_MPTCP, &client, &child);
+		ASSERT_EQ(setsockopt(child, SOL_SOCKET, SO_TIMESTAMPING_NEW, &opt, optlen), 0);
+		ASSERT_EQ(write(client, &byte, 1), 1);
+		ASSERT_EQ(recvmsg(child, &msg, 0), 1);
+		ASSERT_EQ(msg.msg_flags & MSG_CTRUNC, 0);
+		cmsg = CMSG_FIRSTHDR(&msg);
+		ASSERT_NE(cmsg, NULL);
+		ASSERT_EQ(cmsg->cmsg_level, SOL_SOCKET);
+		ASSERT_EQ(cmsg->cmsg_type, SO_TIMESTAMPING_NEW);
+		ASSERT_EQ(cmsg->cmsg_len, CMSG_LEN(sizeof(ts)));
+		memcpy(&ts, CMSG_DATA(cmsg), sizeof(ts));
+		ASSERT_GT(ts.ts[0].tv_sec, 0);
+		ASSERT_GE(ts.ts[0].tv_nsec, 0);
+		ASSERT_LT(ts.ts[0].tv_nsec, 1000000000);
+		close(child);
+		close(client);
+	}
+}
+
+TEST_F(sockopt, defer_accept)
+{
+	struct pollfd pfd = { .fd = self->server.fd, .events = POLLIN };
+	int client, child, timeout = 10;
+	char byte = 'x';
+
+	ASSERT_EQ(setsockopt(self->server.fd, IPPROTO_TCP, TCP_DEFER_ACCEPT,
+			     &timeout, sizeof(timeout)), 0);
+	start_listener(_metadata, &self->server);
+	client = socket(variant->family, SOCK_STREAM, IPPROTO_TCP);
+	ASSERT_GE(client, 0);
+	ASSERT_EQ(connect(client, &self->server.addr.sa, self->server.addrlen), 0);
+
+	/* The TCP handshake alone should not wake the MPTCP listener. */
+	ASSERT_EQ(poll(&pfd, 1, 100), 0);
+	ASSERT_EQ(write(client, &byte, 1), 1);
+	ASSERT_EQ(poll(&pfd, 1, 5000), 1);
+	ASSERT_EQ(pfd.revents, POLLIN);
+	child = accept(self->server.fd, NULL, NULL);
+	ASSERT_GE(child, 0);
+	ASSERT_EQ(read(child, &byte, 1), 1);
+	ASSERT_EQ(byte, 'x');
+	close(child);
+	close(client);
+}
+
+static int read_int_opt(struct __test_metadata *_metadata, int fd, int level, int opt)
+{
+	int val;
+	socklen_t len = sizeof(val);
+
+	ASSERT_EQ(getsockopt(fd, level, opt, &val, &len), 0);
+	ASSERT_EQ(len, sizeof(val));
+	return val;
+}
+
+TEST_F(sockopt, freebind)
+{
+	int level = variant->family == AF_INET ? IPPROTO_IP : IPPROTO_IPV6;
+	int opt = variant->family == AF_INET ? IP_FREEBIND : IPV6_FREEBIND;
+	int child, client, on = 1;
+
+	ASSERT_EQ(setsockopt(self->server.fd, level, opt, &on, sizeof(on)), 0);
+	start_listener(_metadata, &self->server);
+	connect_pair(_metadata, &self->server, IPPROTO_TCP, &client, &child);
+	ASSERT_EQ(read_int_opt(_metadata, child, level, opt), 1);
+	close(child);
+	close(client);
+}
+
+TEST_F(sockopt, v6only)
+{
+	struct sockaddr_in6 mapped = { .sin6_family = AF_INET6 };
+	int on = 1;
+
+	if (variant->family != AF_INET6)
+		SKIP(return, "IPv6 only");
+
+	ASSERT_EQ(inet_pton(AF_INET6, "::ffff:127.0.0.1", &mapped.sin6_addr), 1);
+	ASSERT_EQ(setsockopt(self->server.fd, IPPROTO_IPV6, IPV6_V6ONLY,
+			     &on, sizeof(on)), 0);
+	ASSERT_EQ(read_int_opt(_metadata, self->server.fd, IPPROTO_IPV6, IPV6_V6ONLY), 1);
+	ASSERT_EQ(bind(self->server.fd, (struct sockaddr *)&mapped, sizeof(mapped)), -1);
+	ASSERT_EQ(errno, EINVAL);
+}
+
+static void check_bound_device(struct __test_metadata *_metadata,
+			       struct listener *server)
+{
+	int client, child;
+	socklen_t len;
+	char name[IFNAMSIZ];
+
+	start_listener(_metadata, server);
+	connect_pair(_metadata, server, IPPROTO_TCP, &client, &child);
+	len = sizeof(name);
+	ASSERT_EQ(getsockopt(child, SOL_SOCKET, SO_BINDTODEVICE, name, &len), 0);
+	ASSERT_STREQ(name, "lo");
+	ASSERT_EQ(read_int_opt(_metadata, child, SOL_SOCKET, SO_BINDTOIFINDEX),
+		  if_nametoindex("lo"));
+	close(child);
+	close(client);
+}
+
+TEST_F(sockopt, bind_to_ifindex)
+{
+	int ifindex = if_nametoindex("lo");
+
+	ASSERT_GT(ifindex, 0);
+	ASSERT_EQ(setsockopt(self->server.fd, SOL_SOCKET, SO_BINDTOIFINDEX,
+			     &ifindex, sizeof(ifindex)), 0);
+	check_bound_device(_metadata, &self->server);
+}
+
+TEST_F(sockopt, bind_to_device)
+{
+	ASSERT_EQ(setsockopt(self->server.fd, SOL_SOCKET, SO_BINDTODEVICE,
+			     "lo", sizeof("lo")), 0);
+	check_bound_device(_metadata, &self->server);
+}
+
+TEST_F(sockopt, debug)
+{
+	int on = 1, client, child;
+
+	start_listener(_metadata, &self->server);
+	if (setsockopt(self->server.fd, SOL_SOCKET, SO_DEBUG, &on, sizeof(on))) {
+		ASSERT_EQ(errno, EACCES);
+		SKIP(return, "SO_DEBUG needs CAP_NET_ADMIN in the initial user namespace");
+	}
+	connect_pair(_metadata, &self->server, IPPROTO_TCP, &client, &child);
+	ASSERT_EQ(read_int_opt(_metadata, child, SOL_SOCKET, SO_DEBUG), 1);
+	close(child);
+	close(client);
+}
+
+TEST_F(sockopt, priority_and_incoming_cpu)
+{
+	static const int opts[] = { SO_PRIORITY, SO_INCOMING_CPU };
+	unsigned int i;
+
+	start_listener(_metadata, &self->server);
+	for (i = 0; i < ARRAY_SIZE(opts); i++) {
+		int value = 2;
+
+		ASSERT_EQ(setsockopt(self->server.fd, SOL_SOCKET, opts[i],
+				     &value, sizeof(value)), 0);
+		ASSERT_EQ(read_int_opt(_metadata, self->server.fd, SOL_SOCKET, opts[i]), value);
+	}
+}
+
+TEST_F(sockopt, buffer_sizes)
+{
+	static const int opts[] = { SO_SNDBUF, SO_RCVBUF };
+	int child, client, size = 8192;
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(opts); i++)
+		ASSERT_EQ(setsockopt(self->server.fd, SOL_SOCKET, opts[i],
+				     &size, sizeof(size)), 0);
+	start_listener(_metadata, &self->server);
+	connect_pair(_metadata, &self->server, IPPROTO_TCP, &client, &child);
+	for (i = 0; i < ARRAY_SIZE(opts); i++)
+		ASSERT_EQ(read_int_opt(_metadata, child, SOL_SOCKET, opts[i]),
+			  read_int_opt(_metadata, self->server.fd, SOL_SOCKET, opts[i]));
+	close(child);
+	close(client);
+}
+
+TEST_HARNESS_MAIN
