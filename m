Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234585;
	b=KALS6N4FVTC1G2T1JLiNXsJgzpelskC4REpJjIEBwtWkIn0zkSlNxIWcue4r8XeeeMUZ
	 9yWZRm5/gSwlY6uXjnnw6sBsnLs+hppivWfE9AUq//6Dyh9bgKPMkoVNtReNMjAynq5YQ
	 TTzxXG9LNaSc3DrJ7d0gPvXVpCbk6wYWzQ++/m6qMDSgWWVYGG+pCcPVmERg544cZst/N
	 h5FZmLJkijC1OgKG/89PtN4W/kVizjvDBohVj4d4sIlEvJW5mZ5DfwPI0XpULtaDxEbSz
	 jkFb+nNI/SeI/ggcKeWHh0+a1wX0hjyC+F5LfcrdnboD8f5xlg3TEaUq0FdR6Y8biHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234585;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aiVm1nFZsGswgc2ZaAV2cjmWt+3v9U6TxZyWNENXH4g=;
	b=E/1bVrEu6U//42JxDCSrR1SI4nh+kgJAW7oY0seP2C/h07a5ZirPQ8EyfayqbVVdSqZ0
	 vbiiFB3knB2Cbxf0ll13ej9gpr11CUYL6at1awZQmbi4246MY9Oc7cjk/Rcw8+5A1LScw
	 HB8WmlmanIA5by9oxyl1EeerRLyCX9MWktFOk8XXSYKDNlApN2Ft2E5xhdDUaX+CLf5Uo
	 oaJ5god19RJBUxLxkWH5TbR6m2E/EEJCp96Zc5eIbrfO8Yla/oM34R5eZ/H7Agvr6lVo2
	 HuKV1evZ4Hy0LouFWnytwB9xujtAYiAdiM3d1GAdPid2pVEaPv+KKrfuD13c+9+YU1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cI0ZqcOG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D7B606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 21:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cI0ZqcOG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5908D1F000D9;
	Fri, 25 Dec 2026 21:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798234585;
	bh=aiVm1nFZsGswgc2ZaAV2cjmWt+3v9U6TxZyWNENXH4g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cI0ZqcOG8ew7Wu+JsOmLcZQCyteSQBRoWDULAIo2Qjb3llMb2t7KNrYcFBFLLneau
	 v0aKTG0OYLCyieAlNj65qC8yKNsuHCkbmX4NGvVh4h3wPgx1JjXEAH0rhLzyKjb9X+
	 gjDbhf5uFLqq0hhjowjbAsT8Q3l1e8GFSHtRpeHG+nyVdwcJJ1ngv49xQoGQ/Izw6P
	 ShBRmLCmM4lXCoBaWPbZSEWU1L67v9Ks+Uai+T2XdvP7VHt4xoPbGm0LQwFoj8TaXz
	 srlB2Tc7slS4Mpn6bgU35XGZLIfCUiN4KoGWA+k793/f2E6lLc5Dq92DakJRXsSfz6
	 2OvmV7+syovqw==
Subject: Re: [PATCH mptcp-next v10 2/2] selftests: mptcp: bpf: exercise the
 subflow avoid flag
From: netdev-bot+sashiko@kernel.org
To: kalpan.jani@mpiricsoftware.com
Cc: mptcp@lists.linux.dev, shardul.b@mpiricsoftware.com, janak@mpiric.us,
 kalpanjani009@gmail.com, kuba@kernel.org
Date: Fri, 25 Dec 2026 21:36:24 +0000
Message-ID: <179823458494.3131.8007195802715878139@kernel.org>
In-Reply-To: <20261224083732.3480622-3-kalpan.jani@mpiricsoftware.com>
References: <20261224083732.3480622-3-kalpan.jani@mpiricsoftware.com>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 6 (3) · Low: 3 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message describes only a new avoidance selftest.
- [Medium] send_recv_server() takes the MPTCP_FULL_INFO snapshot as soon
  as its last send() returns, not after the client has received all data.
- [Medium] network_helpers.c includes include/uapi/linux/mptcp.h by
  relative path.
- [Medium] has_bytes_sent_on_path() returns false both when the requested
  path exists with zero bytes and when no such path exists.
- [Medium] The avoid subtest infers that avoidance works from ADDR_2
  having zero bytes_sent.
- [Medium] send_data_and_verify() starts the 10 MiB transfer right after
  connect_to_fd() without waiting for the second subflow.
- [Low] With 32-bit userspace on a 64-bit kernel, where 32-bit pointers
  have four-byte alignment, send_recv_server() misreads struct…
- [Low] If the new statistics collection in send_recv_server() fails, the
  thread sets the shared `stop` flag although all data was sent…
- [Low] selftests/bpf: deprecated CHECK() macro retained in
  send_data_and_verify()

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but if accept()
  in send_recv_server() fails with EINTR, the retry loop never calls…
- [Medium] This problem wasn't introduced by this patch, but the
  scheduler subtests can report success without running any traffic…
- [Medium] This problem wasn't introduced by this patch, but sched_init()
  mishandles endpoint_init() results.
- [Low] This problem wasn't introduced by this patch, but
  send_data_and_verify() leaks client_fd when the transfer helper or…

--

selftests: mptcp: bpf: exercise the subflow avoid flag

This commit adds a BPF scheduler selftest for scheduler-controlled subflow
avoidance. It also adds a send_recv_data_with_mptcp_stats() helper that
collects MPTCP_FULL_INFO on the server socket, and switches the shared
send_data_and_verify() path checks from ss output to those statistics.

> Add a BPF scheduler selftest for scheduler-controlled subflow
> avoidance.
>
> Verify the selected paths using MPTCP_FULL_INFO statistics and
> check that traffic is sent over the preferred subflow while the
> avoided subflow carries no data.

[Severity: Medium]
Should the commit message mention that the existing scheduler subtests change
too? It describes only the new avoid test, but send_data_and_verify() in
tools/testing/selftests/bpf/prog_tests/mptcp.c is shared by default, first,
bkup, rr, red and burst.

All of those move from an ss query made after the transfer to a server-side
MPTCP_FULL_INFO snapshot. They also gain a new pass condition:

	if (!ASSERT_GE(stats.num_subflows, 2, "two subflows established")) {

Before this patch, first and bkup passed even if the ADDR_2 subflow never
appeared. They now fail in that case.

The pthread_join() error handling in __send_recv_data() also changes for all
send_recv_data() users.

Could this rework be split into a preparatory patch, or at least be described
here along with the reason the ss check had to go?

> diff --git a/tools/testing/selftests/bpf/network_helpers.c b/tools/testing/selftests/bpf/network_helpers.c
> index 70c6e4271ca1e..2a80f2a4249b5 100644
> --- a/tools/testing/selftests/bpf/network_helpers.c
> +++ b/tools/testing/selftests/bpf/network_helpers.c

[ ... ]

> @@ -22,8 +25,12 @@
>  
>  #include <linux/ip.h>
>  #include <netinet/udp.h>
> -#include <netinet/tcp.h>
>  #include <net/if.h>
> +#include "../../../../include/uapi/linux/mptcp.h"

[Severity: Medium]
Can this break the build of network_helpers.c on hosts with older kernel
headers? include/uapi/linux/mptcp.h itself contains:

	#include <linux/mptcp_pm.h>

There is no copy of that file under tools/include/uapi, and the COMMON_CFLAGS
include paths in Makefile.buildvars add neither include/uapi nor usr/include.
The nested include can then only come from the system headers of the build
host.

If those headers lack linux/mptcp_pm.h, test_progs and xdp_features fail to
compile, not just the MPTCP test.

prog_tests/mptcp.c avoids this dependency by defining the MPTCP constants and
structures it needs locally. Could the same be done here?

> +
> +#ifndef SOL_MPTCP
> +#define SOL_MPTCP 284
> +#endif

[ ... ]

>  struct send_recv_arg {
>  	int		fd;
>  	uint32_t	bytes;
>  	int		stop;
> +	struct mptcp_test_stats *stats;
>  };
>  
>  static void *send_recv_server(void *arg)

[Severity: Medium]
This isn't a bug introduced by this patch, but can send_recv_server() in
network_helpers.c spin forever if accept() fails with EINTR? The retry loop
does not call accept() again:

	fd = accept(a->fd, NULL, NULL);
	while (fd == -1) {
		if (errno == EINTR)
			continue;
		err = -errno;
		goto done;
	}

Neither fd nor errno changes after the continue, and the loop does not look
at a->stop, so __send_recv_data() would then hang in pthread_join().

Should the accept() call be inside the loop?

> @@ -691,22 +753,92 @@ static void *send_recv_server(void *arg)
>  	}
>  
>  done:
> -	if (fd >= 0)
> +	if (fd >= 0) {
> +		if (a->stats && !err) {

[ ... ]

> +			if (getsockopt(fd, SOL_MPTCP, MPTCP_FULL_INFO,
> +				       &mfi, &optlen)) {

[Severity: Medium]
Is this snapshot taken too early? send_recv_server() calls getsockopt() as
soon as its last send() returns, while the client may still be in its receive
loop in __send_recv_data().

On an MPTCP socket, send() only guarantees that the data was copied to the
msk queue. Pending data can still be scheduled on any subflow afterwards:

__mptcp_check_push()
  __mptcp_subflow_push_pending()
    mptcp_sched_get_send()

tcpi_bytes_sent is also only advanced when TCP transmits the data.

The "shouldn't have bytes_sent" checks in send_data_and_verify(), including
the one the avoid subtest relies on, would then miss the tail of the transfer.
The "should have bytes_sent" and num_subflows >= 2 checks also become
timing-dependent.

The previous ss query ran after send_recv_data() had returned, so after full
reception.

Could the server wait until the client has received total_bytes before calling
getsockopt(), while keeping the accepted fd open?

> +				int saved_errno = errno;
> +
> +				err = -saved_errno;
> +			} else if (mfi.num_subflows > MAX_MPTCP_TEST_SUBFLOWS) {
> +				err = -E2BIG;
> +			} else if (mfi.size_tcpinfo_kernel < tcp_info_size ||
> +				   mfi.size_sfinfo_kernel < sizeof(sfinfo[0])) {
> +				err = -EINVAL;
> +			} else {
> +				a->stats->num_subflows = mfi.num_subflows;
> +
> +				for (i = 0; i < mfi.num_subflows; i++) {
> +					struct mptcp_subflow_test_stats *stats =
> +						&a->stats->subflows[i];
> +					int family = sfinfo[i].addrs.sa_family;

[Severity: Low]
Does send_recv_server() read the wrong offset here when a 32-bit test_progs
runs on a 64-bit kernel, on ABIs where 32-bit pointers have four-byte
alignment?

struct mptcp_subflow_info has a __u32 id followed by addrs, which contains a
pointer-aligned member:

	struct mptcp_subflow_info {
		__u32				id;
		struct mptcp_subflow_addrs	addrs;
	};

addrs then starts at offset 4 in userspace (260-byte record) and at offset 8
in the kernel (264-byte record). mptcp_getsockopt_full_info() copies a prefix
of the native kernel layout with no compat conversion.

The size_sfinfo_kernel check only rejects kernel records smaller than the
userspace one, so the larger layout is accepted. sa_family is then read from
zeroed padding, and every scheduler subtest fails with -EAFNOSUPPORT.

Should the check also reject a kernel record size that differs from
sizeof(sfinfo[0])?

> +
> +					switch (family) {

[ ... ]

> +					default:
> +						err = -EAFNOSUPPORT;
> +						break;
> +					}
> +
> +					if (err)
> +						break;
> +
> +					stats->bytes_sent = tcp_info[i].tcpi_bytes_sent;
> +				}
> +			}
> +		}
> +
>  		close(fd);
> +	}
> +
>  	if (err) {
>  		WRITE_ONCE(a->stop, 1);

[Severity: Low]
What happens to the client when only the statistics collection fails? In
send_recv_server(), a getsockopt() failure or one of the new -E2BIG, -EINVAL
or -EAFNOSUPPORT results now sets a->stop, although all data was sent
successfully.

If the client is still draining valid data, it leaves this loop early:

	while (bytes < total_bytes && !READ_ONCE(arg.stop)) {

__send_recv_data() then logs a short read and sets err to -EINTR. The later
assignment keeps that value, so the statistics error is lost from the return
value:

	err = err ? : PTR_ERR(thread_ret);

Could statistics errors be kept separate from transfer errors, or the
statistics be collected after the client has finished?

>  		return ERR_PTR(err);
>  	}
> +
>  	return NULL;
>  }

[ ... ]

> diff --git a/tools/testing/selftests/bpf/prog_tests/mptcp.c b/tools/testing/selftests/bpf/prog_tests/mptcp.c
> index d77c9f8c53c75..b0ce54486b54f 100644
> --- a/tools/testing/selftests/bpf/prog_tests/mptcp.c
> +++ b/tools/testing/selftests/bpf/prog_tests/mptcp.c

[ ... ]

> @@ -648,20 +650,37 @@ static int sched_init(char *flags, char *sched)
>  	return -1;
>  }

[Severity: Medium]
This is a pre-existing issue, but does sched_init() in prog_tests/mptcp.c
handle the endpoint_init() results correctly? It only checks for negative
values:

	if (endpoint_init(flags, 2) < 0)
		return -1;

endpoint_add() returns the raw SYS_NOFAIL() status, so a failed "ip mptcp
endpoint add" gives a positive value and is treated as success.

In the other direction, when ip mptcp is not supported, endpoint_init() calls
test__skip() and returns -1. The ASSERT_OK(err, "sched_init") in
test_default() and test_bpf_sched() then turns that skip into a failure.

>  
> -static int ss_search(char *src, char *dst, char *port, char *keyword)
> +static bool has_bytes_sent_on_path(const struct mptcp_test_stats *stats,
> +				   const char *src, const char *dst)
>  {

[ ... ]

> +		if (sin_local->sin_family == AF_INET &&
> +		    sin_remote->sin_family == AF_INET &&
> +		    sin_local->sin_addr.s_addr == expected_src.s_addr &&
> +		    sin_remote->sin_addr.s_addr == expected_dst.s_addr &&
> +		    stats->subflows[i].bytes_sent > 0)
> +			return true;
> +	}
>  
> -static int has_bytes_sent(char *dst)
> -{
> -	return ss_search(ADDR_1, dst, "sport", "bytes_sent:");
> +	return false;

[Severity: Medium]
Can the caller tell a path that carried zero bytes from a path that does not
exist? has_bytes_sent_on_path() returns false in both cases, and the
WITHOUT_DATA branch in send_data_and_verify() accepts either one:

	CHECK(has_bytes_sent_on_path(&stats, ADDR_1, ADDR_2), sched,
	      "shouldn't have bytes_sent on addr2\n");

The num_subflows >= 2 assertion does not settle this.
mptcp_getsockopt_full_info() counts every conn_list entry whatever its
addresses or state, and __mptcp_subflow_connect() adds outgoing subflows to
that list before the connection is established.

For example, the server msk can start an ADDR_2 -> ADDR_1 subflow, because
client and server share one namespace. While listed, that entry satisfies the
count without matching the expected path.

The avoid, first and bkup subtests could then pass without an ADDR_1 -> ADDR_2
subflow being present. Would it make sense to check for the path separately
from its byte counter?

>  }
>  
>  static void send_data_and_verify(char *sched, bool addr1, bool addr2)
>  {
>  	struct timespec start, end;
> +	struct mptcp_test_stats stats = {};
>  	int server_fd, client_fd;
>  	unsigned int delta_ms;
>  
> @@ -676,8 +695,9 @@ static void send_data_and_verify(char *sched, bool addr1, bool addr2)
>  	if (clock_gettime(CLOCK_MONOTONIC, &start) < 0)
>  		goto fail;

[Severity: Medium]
This isn't a bug introduced by this patch, but can the scheduler subtests
report success without running any traffic check? If either clock_gettime()
call in send_data_and_verify() fails, the function returns without recording
an error.

test_default() and test_bpf_sched() do the same when netns_new() returns
NULL:

	netns = netns_new(NS_TEST, true);
	if (!netns)
		goto fail;

test__end_subtest() counts a subtest with no recorded error and no skip flag
as a success. The new avoid subtest inherits these paths.

>  
> -	if (!ASSERT_OK(send_recv_data(server_fd, client_fd, total_bytes),
> -		       "send_recv_data"))
> +	if (!ASSERT_OK(send_recv_data_with_mptcp_stats(server_fd, client_fd,
> +						       total_bytes, &stats),
> +		       "send_recv_data_with_mptcp_stats"))
>  		goto fail;

[Severity: Low]
This is a pre-existing issue, but does send_data_and_verify() leak client_fd
on this path? The fail label closes only server_fd:

	close(client_fd);
fail:
	close(server_fd);

The same happens when either clock_gettime() call fails after
connect_to_fd() has succeeded.

The patch adds new ways to get here, through the statistics errors returned by
send_recv_data_with_mptcp_stats(), and closes client_fd by hand only in its
own new branches. Would a close_client label before fail cover every path?

>  
>  	if (clock_gettime(CLOCK_MONOTONIC, &end) < 0)
> @@ -686,14 +706,30 @@ static void send_data_and_verify(char *sched, bool addr1, bool addr2)
>  	delta_ms = (end.tv_sec - start.tv_sec) * 1000 + (end.tv_nsec - start.tv_nsec) / 1000000;
>  	printf("%s: %u ms\n", sched, delta_ms);
>  
> +	if (!ASSERT_GE(stats.num_subflows, 2, "two subflows established")) {

[Severity: Medium]
Is anything guaranteeing that the second subflow has joined by this point?
send_data_and_verify() starts the 10 MiB transfer right after connect_to_fd(),
and the MP_JOIN is created asynchronously by the path manager worker.

The client sends no data in this test, so its msk only becomes fully
established when the server's data arrives:

check_fully_established()
  mptcp_pm_fully_established()
    schedules the PM worker, which starts the join

The join therefore always races with the measured transfer.

If it completes too late, this new assertion fails although the scheduler is
correct. If it completes after the last scheduling decision but before the
snapshot, the avoid subtest passes without testing avoidance.

The file already has wait_for_new_subflows(), used by run_subflow(). Could
something similar be done here before the transfer? run_subflow() also sends a
byte first so that the connection becomes fully established, so the wait
alone would not be enough.

> +		close(client_fd);
> +		goto fail;
> +	}

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/mptcp_bpf_avoid.c b/tools/testing/selftests/bpf/progs/mptcp_bpf_avoid.c
> new file mode 100644
> index 0000000000000..1eb39d8cfe013
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/mptcp_bpf_avoid.c
> @@ -0,0 +1,74 @@

[ ... ]

> +	bpf_for_each(mptcp_subflow, subflow, (struct sock *)msk) {
> +		/*
> +		 * ADDR_2 is the peer's additional endpoint (ID 1).
> +		 * Avoid it independently of iterator ordering.
> +		 */
> +		if (subflow->remote_id == 1 && !ptr->avoid_marked) {
> +			mptcp_subflow_set_avoid(subflow, 42);
> +			ptr->avoid_marked = true;
> +		}

[Severity: Medium]
How does the test know that this branch ever ran? test_avoid() in
prog_tests/mptcp.c only checks that ADDR_2 has zero bytes_sent, and never
confirms that bpf_avoid_get_send() saw the ADDR_2 subflow, marked it, or
scheduled it alongside the preferred one.

The kernel filtering under test in mptcp_sched_get_subflow_state() only runs
when both eligible and avoided subflows are scheduled:

	if (READ_ONCE(subflow->scheduled) &&
	    READ_ONCE(subflow->avoid))
		mptcp_subflow_set_scheduled(subflow, false);

If the subflow joins after the last scheduling decision, for example because
mptcp_finish_join() deferred it to join_list, bpf_avoid_get_send() returns 0
with the initial subflow alone. num_subflows can still be 2 and ADDR_2 still
has zero bytes, so the test passes even if mptcp_subflow_set_avoid() or the
filtering is broken.

Could userspace check avoid_marked, or the MPTCP_SUBFLOW_FLAG_AVOID flag that
subflow_get_info() already exports through diag?

> +
> +		if (mptcp_subflow_active(subflow)) {
> +			mptcp_subflow_set_scheduled(subflow, true);
> +			scheduled = true;
> +		}
> +	}

[ ... ]

> @@ -686,14 +706,30 @@ static void send_data_and_verify(char *sched, bool addr1, bool addr2)
>  	delta_ms = (end.tv_sec - start.tv_sec) * 1000 + (end.tv_nsec - start.tv_nsec) / 1000000;
>  	printf("%s: %u ms\n", sched, delta_ms);
>  
> +	if (!ASSERT_GE(stats.num_subflows, 2, "two subflows established")) {
> +		close(client_fd);
> +		goto fail;
> +	}
> +
> +	if (!ASSERT_LE(stats.num_subflows, MAX_MPTCP_TEST_SUBFLOWS,
> +		       "subflow count within stats capacity")) {
> +		close(client_fd);
> +		goto fail;
> +	}
> +
>  	if (addr1)
> -		CHECK(has_bytes_sent(ADDR_1), sched, "should have bytes_sent on addr1\n");
> +		CHECK(!has_bytes_sent_on_path(&stats, ADDR_1, ADDR_1), sched,
> +		      "should have bytes_sent on addr1\n");
>  	else
> -		CHECK(!has_bytes_sent(ADDR_1), sched, "shouldn't have bytes_sent on addr1\n");
> +		CHECK(has_bytes_sent_on_path(&stats, ADDR_1, ADDR_1), sched,
> +		      "shouldn't have bytes_sent on addr1\n");
> +
>  	if (addr2)
> -		CHECK(has_bytes_sent(ADDR_2), sched, "should have bytes_sent on addr2\n");
> +		CHECK(!has_bytes_sent_on_path(&stats, ADDR_1, ADDR_2), sched,
> +		      "should have bytes_sent on addr2\n");
>  	else
> -		CHECK(!has_bytes_sent(ADDR_2), sched, "shouldn't have bytes_sent on addr2\n");
> +		CHECK(has_bytes_sent_on_path(&stats, ADDR_1, ADDR_2), sched,
> +		      "shouldn't have bytes_sent on addr2\n");
>  
>  	close(client_fd);
>  fail:

[Severity: Low]
Could these four checks in send_data_and_verify() use the ASSERT_*()
macros instead? CHECK() is deprecated in the BPF selftests and should not
be used in new tests or when updating existing ones. This patch rewrites
all four calls to use has_bytes_sent_on_path(), and already adds
ASSERT_GE() and ASSERT_LE() just above them.

CHECK() also fails when its condition is true, so each condition reads as
the opposite of its message. Comparing against the expected value would
avoid that and remove the if/else pairs, for example:

	ASSERT_EQ(has_bytes_sent_on_path(&stats, ADDR_1, ADDR_1), addr1,
		  "bytes_sent on addr1");
	ASSERT_EQ(has_bytes_sent_on_path(&stats, ADDR_1, ADDR_2), addr2,
		  "bytes_sent on addr2");

These are the last CHECK() users in prog_tests/mptcp.c, so the file-scope
static int duration could then be removed as well.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224083732.3480622-1-kalpan.jani%40mpiricsoftware.com
