with open('received_output.txt', 'r') as code_output, open('expected_output.txt', 'r') as req_output:
    code_output = code_output.read().strip()
    req_output = req_output.read().strip()

if code_output == req_output:
    print('PASS')
elif code_output != req_output:
    print('FAIL')
else:
    print('error')