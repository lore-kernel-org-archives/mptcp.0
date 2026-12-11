Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022614;
	b=FmqskhUj+E1H+U1i1YY/jrTm7TUcyxzWHfuOr1i3lYLSRTknRhw5QHQIOyWdnYf1Eo6f
	 Jod7fnDDLDqTRSfJSPFk+AkkjHKpt9YdwBEi7eVdSsX0DOSLlRf0If4idKzEe26uuxkZt
	 9+CiPuKAa2HcVkAV2rd90pYjek2vc+o4p1S/NZOhbBPYlwKh8HUa1btoTcHuZoFXlOYvO
	 VcCQf8e+bF5EZqUg90o72+qfI7Li+u+GrV1rr96jiUKjle5TE8rZbzv3MxGhAJvd/9OrH
	 Uk49gEYwWHy/LfI0yWbRVGAqp0Hfz7bfWdprShiK6w74PNr0Apxgc5ZhIdXP0fdd8uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022614;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cfriU4BfLXAsX6/jYjsMPmdY0oo+g6mS2x6xqpoc844=;
	b=bALw3yH81e/1v0Ns9ntO5Bwim1nL5mgXb3HAXgGLUJ3FST8kGV7AJ7pbLf044gwNjwXv
	 //Hm8/S+DRJWriOOFpRwjOXAElsneVDuRUr4JK7Fo+9UPkKOYRaGga9gMiTtG8gOft2c5
	 kYTE2KB7Mjkv+QGr1ZgJdgFFjP9rrjkE5XZ8guBysORCksYls2qf5n6uss/Wv6eUcPUyJ
	 dmrJARvbSpCl8avB9du54wmUJ7ExSCBbTRjZKUkm5i8fiQheEXG4pTNj1KAjudvh1NzBi
	 CfFBQxnEsDtfNi026suDz0JHeZxak4E/xsWObGfyOV33UiyZO+qnCIIUO5F6XZfj5KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBqmWnZ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A772C606A31A
	for <mptcp@lists.linux.dev>; Fri, 11 Dec 2026 20:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBqmWnZ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F0031F01564;
	Fri, 11 Dec 2026 20:56:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022614;
	bh=cfriU4BfLXAsX6/jYjsMPmdY0oo+g6mS2x6xqpoc844=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YBqmWnZ5oH+tbi3LU+ZrVL0AjCsPMAGJ1Wvt/SgdSBfWoTHsD2r5yDHyXQHS4Yrfs
	 ZJxf4p8gwwinYfOvrjtwai3N7k4gz/8Pe5uRd35LWTAyzahJ81qQ5NdRFzJSj0QrxU
	 Mdm/Yhcb2z7iEBXwS/3B81+0gy21Bt/J15zOyKz0z0Jj2chNicr+EVeJJm8K5WaWTC
	 fs6Wc4/gpXg4TL7V/7Asxq4+l2qpCkO6DOy6uL0A0V6BK45/mbWiTqbr1rajecA366
	 Q7/Qvmn3H4abS7ztgKRho9dotn0he3ZQ8y5LAn8HOGicgEMYcEUVx+5c9cicoXrBSq
	 E+nfL2GvrvUWg==
Subject: Re: [PATCH mptcp-next v16 12/12] selftests: mptcp: sockopt: check
 RECVERR errqueue
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 11 Dec 2026 20:56:53 +0000
Message-ID: <179702261380.3145.17681298900736142749@kernel.org>
In-Reply-To: <b22bf5204e4a7434c6eda905fe6da9550c867a22.1796884991.git.tanggeliang@kylinos.cn>
References: <b22bf5204e4a7434c6eda905fe6da9550c867a22.1796884991.git.tanggeliang@kylinos.cn>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] selftests/mptcp: test_recverr_errqueue_one() masks EAGAIN
  failures as PASS
- [Low] In tools/testing/selftests/net/mptcp/mptcp_sockopt.sh, init()
  loads the nft ruleset that turns SYNs to port 12345 into ICMP port-…

--

selftests: mptcp: sockopt: check RECVERR errqueue

This commit adds ICMP error queue checks to mptcp_sockopt. The shell
script installs an nft rule in the sandbox namespace so that SYNs to port
12345 are rejected with ICMP. The C client then checks the
sock_extended_err records for IPv4, IPv6 and v4-mapped addresses, and
skips the check on kernels lacking RECVERR or ICMP errqueue forwarding
unless SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES is set.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_sockopt.sh b/tools/testing/selftests/net/mptcp/mptcp_sockopt.sh
> index ef2738720e249..719ce0894faa9 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_sockopt.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_sockopt.sh
> @@ -70,6 +70,12 @@ init()
>  {
>  	mptcp_lib_ns_init ns1 ns2 ns_sbox
>  
> +	ip netns exec "$ns_sbox" nft -f - <<-EOF
> +		add table inet recverr
> +		add chain inet recverr in { type filter hook input priority 0; }
> +		add rule inet recverr in tcp dport 12345 reject
> +	EOF
> +

[Severity: Low]
Should the exit status of this nft command be checked?

The ruleset might fail to load, for example if nft_reject_inet is not
available or the installed nft rejects the syntax. In that case the SYN
to port 12345 gets a TCP RST instead of an ICMP port unreachable.

connect() still fails with ECONNREFUSED, so the connect checks in
test_recverr_errqueue_one() pass. A RST queues nothing on the error queue,
so check_ee_record() gets EAGAIN, returns -1, and this branch is taken:

mptcp_sockopt.c:test_recverr_errqueue_one() {
    ...
	if (check_ee_record(fd, origin)) {
		if (!expect_all_features()) {
			fprintf(stderr, "ICMP errqueue not supported, SKIP\n");
			goto out;
		}
		xerror("no ICMP error record after rejected connect");
	}
    ...
}

The binary exits 0. do_mptcp_sockopt_tests() only checks the exit code,
so "sockopt v4" and "sockopt v6" are reported as passing even though the
new errqueue check was skipped.

When SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES is set, the test fails
instead. The message then suggests missing kernel support, when the real
cause is that the reject rule was never installed.

Could init() fail or skip explicitly when nft fails? Another option is to
check the rule after loading it, the way check_mark() checks the rules
added by add_mark_rules().

>  	local i
>  	for i in $(seq 1 4); do
>  		ip link add ns1eth$i netns "$ns1" type veth peer name ns2eth$i netns "$ns2"

[ ... ]

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c b/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
> --- a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
> +++ b/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
> @@ -833,6 +837,149 @@ static void test_ip_recverr_sockopt(int fd)
>  		xerror("IP(V6)_RECVERR off mismatch val=%d len=%u", val, s);
>  }
>  
> +#define RECVERR_REJECT_PORT "12345"
> +
> +static int check_ee_record(int fd, int origin)
> +{
> +	union {
> +		struct cmsghdr align;
> +		char buf[CMSG_SPACE(sizeof(struct sock_extended_err) +
> +				    sizeof(struct sockaddr_in6))];
> +	} control;
> +	struct sockaddr_storage name;
> +	unsigned char data[128];
> +	struct iovec iov = { .iov_base = data, .iov_len = sizeof(data) };
> +	struct msghdr msg = {
> +		.msg_name = &name,
> +		.msg_namelen = sizeof(name),
> +		.msg_iov = &iov,
> +		.msg_iovlen = 1,
> +		.msg_control = control.buf,
> +		.msg_controllen = sizeof(control),
> +	};
> +	int cmsg_type = pf == AF_INET6 ? IPV6_RECVERR : IP_RECVERR;
> +	int cmsg_level = pf == AF_INET6 ? SOL_IPV6 : SOL_IP;
> +	bool icmp6 = origin == SO_EE_ORIGIN_ICMP6;
> +	struct sock_extended_err *ee;
> +	struct cmsghdr *cm;
> +	int r;
> +
> +	r = recvmsg(fd, &msg, MSG_ERRQUEUE | MSG_DONTWAIT);
> +	if (r < 0) {
> +		if (errno == EAGAIN)
> +			return -1;
> +		die_perror("recvmsg MSG_ERRQUEUE");
> +	}
> +	if (msg.msg_flags != MSG_ERRQUEUE)
> +		xerror("errqueue msg flags %x", msg.msg_flags);
> +	if (msg.msg_namelen != (pf == AF_INET6 ? sizeof(struct sockaddr_in6) :
> +					       sizeof(struct sockaddr_in)))
> +		xerror("errqueue name len %u", msg.msg_namelen);
> +
> +	cm = CMSG_FIRSTHDR(&msg);
> +	if (!cm)
> +		xerror("errqueue: no cmsg");
> +	if (cm->cmsg_level != cmsg_level || cm->cmsg_type != cmsg_type)
> +		xerror("errqueue cmsg level %d type %d",
> +		       cm->cmsg_level, cm->cmsg_type);
> +	if (cm->cmsg_len < CMSG_LEN(sizeof(*ee) + msg.msg_namelen))
> +		xerror("errqueue cmsg len %zu", cm->cmsg_len);
> +
> +	ee = (void *)CMSG_DATA(cm);
> +	if (ee->ee_errno != ECONNREFUSED)
> +		xerror("ee_errno %d", ee->ee_errno);
> +	if (ee->ee_origin != origin)
> +		xerror("ee_origin %d", ee->ee_origin);
> +	if (ee->ee_type != (icmp6 ? ICMP6_DST_UNREACH : ICMP_DEST_UNREACH))
> +		xerror("ee_type %d", ee->ee_type);
> +	if (ee->ee_code != (icmp6 ? ICMP6_DST_UNREACH_NOPORT :
> +				    ICMP_PORT_UNREACH))
> +		xerror("ee_code %d", ee->ee_code);
> +	if (SO_EE_OFFENDER(ee)->sa_family != pf)
> +		xerror("offender family %d", SO_EE_OFFENDER(ee)->sa_family);
> +
> +	return 0;
> +}
> +
> +static void test_recverr_errqueue_one(const char *addr, int origin)
> +{
> +	int level = origin == SO_EE_ORIGIN_ICMP6 ? SOL_IPV6 : SOL_IP;
> +	int optname = origin == SO_EE_ORIGIN_ICMP6 ? IPV6_RECVERR : IP_RECVERR;
> +	struct addrinfo hints = {
> +		.ai_family = pf,
> +		.ai_socktype = SOCK_STREAM,
> +		.ai_flags = AI_NUMERICHOST | AI_NUMERICSERV,
> +	};
> +	struct addrinfo *ai;
> +	struct pollfd pfd;
> +	struct msghdr msg = {};
> +	int fd, one = 1, r;
> +
> +	xgetaddrinfo(addr, RECVERR_REJECT_PORT, &hints, &ai);
> +
> +	fd = socket(pf, SOCK_STREAM, IPPROTO_MPTCP);
> +	if (fd < 0)
> +		die_perror("socket MPTCP");
> +
> +	r = connect(fd, ai->ai_addr, ai->ai_addrlen);
> +	if (r != -1 || errno != ECONNREFUSED)
> +		xerror("rejected connect: r=%d errno=%d", r, errno);
> +	r = recvmsg(fd, &msg, MSG_ERRQUEUE | MSG_DONTWAIT);
> +	if (r != -1 || errno != EAGAIN)
> +		xerror("errqueue not empty with RECVERR off, r=%d errno=%d",
> +		       r, errno);
> +	close(fd);
> +
> +	fd = socket(pf, SOCK_STREAM, IPPROTO_MPTCP);
> +	if (fd < 0)
> +		die_perror("socket MPTCP");
> +
> +	r = setsockopt(fd, level, optname, &one, sizeof(one));
> +	if (r) {
> +		if (errno == EOPNOTSUPP && !expect_all_features()) {
> +			fprintf(stderr, "IP(V6)_RECVERR not supported, SKIP\n");
> +			goto out;
> +		}
> +		die_perror("setsockopt IP(V6)_RECVERR");
> +	}
> +
> +	r = connect(fd, ai->ai_addr, ai->ai_addrlen);
> +	if (r != -1 || errno != ECONNREFUSED)
> +		xerror("rejected connect: r=%d errno=%d", r, errno);
> +
> +	if (check_ee_record(fd, origin)) {
> +		if (!expect_all_features()) {
> +			fprintf(stderr, "ICMP errqueue not supported, SKIP\n");
> +			goto out;
> +		}
> +		xerror("no ICMP error record after rejected connect");
> +	}
> +
> +	pfd.fd = fd;
> +	pfd.events = 0;
> +	while (poll(&pfd, 1, 0) == 1 && (pfd.revents & POLLERR)) {
> +		if (check_ee_record(fd, origin))
> +			break;
> +	}
> +	r = recvmsg(fd, &msg, MSG_ERRQUEUE | MSG_DONTWAIT);
> +	if (r != -1 || errno != EAGAIN)
> +		xerror("errqueue not drained, r=%d errno=%d", r, errno);
> +
> +out:
> +	close(fd);
> +	freeaddrinfo(ai);
> +}
> +
> +static void test_ip_recverr_errqueue(void)
> +{
> +	test_recverr_errqueue_one(pf == AF_INET ? "127.0.0.1" : "::1",
> +				  pf == AF_INET ? SO_EE_ORIGIN_ICMP :
> +						  SO_EE_ORIGIN_ICMP6);
> +	if (pf == AF_INET6)
> +		test_recverr_errqueue_one("::ffff:127.0.0.1",
> +					  SO_EE_ORIGIN_ICMP);
> +}
> +
>  static int client(int pipefd)
>  {
>  	int fd = -1;

[Severity: Medium]
When check_ee_record() returns -1 here, recvmsg() on the error queue
returned EAGAIN even though setsockopt(IP_RECVERR / IPV6_RECVERR) just
succeeded. The sockopt is therefore supported. An empty queue after a
rejected connect is exactly what a regression in the MPTCP ICMP
errqueue forwarding would look like.

Without SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES set, which is the
default for a plain make run_tests, the message only goes to stderr
and the function returns normally. mptcp_sockopt then exits 0, and
do_mptcp_sockopt_tests() records sockopt v4 and sockopt v6 as ok.
It is not even reported as a SKIP in the TAP output, so nobody looking
at the results can tell that the new check did not run.

The v6 run makes this more visible. test_ip_recverr_errqueue() first
checks ::1 with SO_EE_ORIGIN_ICMP6 and then ::ffff:127.0.0.1 with
SO_EE_ORIGIN_ICMP. Both origins were made forwardable together in
mptcp_errqueue_skb_forwardable(), so once the ::1 run has seen a
valid record, the feature is known to be present. If the v4-mapped run
then gets EAGAIN, that is a real failure, but it still takes the skip
path and the binary exits 0.

Could the skip be limited to the case where support is really
unknown? For example, test_recverr_errqueue_one() could return whether
it saw a record, and the v4-mapped run could fail hard when the ::1
run succeeded. Would it also make sense to report the skip back to
mptcp_sockopt.sh, for instance through a dedicated exit code, so it
can use mptcp_lib_result_skip instead of recording a pass?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796884991.git.tanggeliang%40kylinos.cn
